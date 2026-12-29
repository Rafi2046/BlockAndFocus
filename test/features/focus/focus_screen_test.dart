import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/app.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/router/app_router.dart';
import 'package:goal_app/core/router/routes.dart';
import 'package:goal_app/core/settings/locale_controller.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/features/focus/data/focus_session_repository.dart';
import 'package:goal_app/features/focus/domain/focus_session.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_clock.dart';
import '../../helpers/pump_app.dart';

void main() {
  Future<(ProviderContainer, int)> openFocus(
    WidgetTester tester, {
    String locale = 'en',
  }) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final container = await createTestContainer(
      overrides: [
        clockProvider.overrideWithValue(FakeClock(DateTime(2026, 12, 28, 9))),
      ],
    );
    await container
        .read(localeControllerProvider.notifier)
        .select(Locale(locale));
    final goalId = await container
        .read(goalRepositoryProvider)
        .create(GoalDraft.blank.copyWith(title: 'Read'));
    final started = await container
        .read(focusSessionRepositoryProvider)
        .start((goalId as Ok<int>).value);
    final session = (started as Ok<FocusSession>).value;
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).push(Routes.focus(session.id));
    await tester.pump(const Duration(seconds: 1));
    await _settle(tester);
    return (container, session.id);
  }

  testWidgets('shows the goal, the time left and pause', (tester) async {
    final (container, _) = await openFocus(tester);
    expect(find.text('Read'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('20 minutes left')), findsOneWidget);
    expect(find.text('Pause'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    await finishApp(tester, container);
  });

  testWidgets('pause then resume', (tester) async {
    final (container, _) = await openFocus(tester);
    await tester.tap(find.text('Pause'));
    await _settle(tester);
    expect(find.text('Paused'), findsOneWidget);
    expect(find.text('Resume'), findsOneWidget);
    await tester.tap(find.text('Resume'));
    await _settle(tester);
    expect(find.text('Pause'), findsOneWidget);
    await finishApp(tester, container);
  });

  testWidgets('ending asks first and keeps going on cancel', (tester) async {
    final (container, _) = await openFocus(tester);
    await tester.tap(find.text('End session'));
    await _settle(tester);
    expect(find.text('Stop here for today?'), findsOneWidget);
    await tester.tap(find.text('Keep going'));
    await _settle(tester);
    expect(find.text('Pause'), findsOneWidget);

    await tester.tap(find.text('End session'));
    await _settle(tester);
    await tester.tap(find.text('End session').last);
    await _settle(tester);
    expect(find.text('Stopped for now'), findsOneWidget);
    await finishApp(tester, container);
  });

  testWidgets('Bangla at 200% text fits', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final (container, _) = await openFocus(tester, locale: 'bn');
    expect(find.text('একটু থামি'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await finishApp(tester, container);
  });
}

/// The timer redraws every second, so the screen never "settles"; pump
/// long enough for transitions and sheets instead.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 250));
  }
}
