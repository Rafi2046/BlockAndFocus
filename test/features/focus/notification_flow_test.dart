import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/app.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/platform/system_settings.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/features/focus/data/focus_session_repository.dart';
import 'package:goal_app/features/focus/domain/focus_session.dart';
import 'package:goal_app/features/focus/view_models/session_supervisor.dart';
import 'package:goal_app/features/focus/view_models/timer_alerts.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:goal_app/features/today/widgets/goal_card.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_clock.dart';
import '../../helpers/fake_notification_service.dart';
import '../../helpers/fake_system_settings.dart';
import '../../helpers/pump_app.dart';

void main() {
  late FakeClock clock;
  late FakeNotificationService notifications;

  Future<ProviderContainer> launch(
    WidgetTester tester, {
    Future<void> Function(ProviderContainer)? before,
  }) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final container = await createTestContainer(
      notifications: notifications,
      overrides: [
        clockProvider.overrideWithValue(clock),
        systemSettingsProvider.overrideWithValue(FakeSystemSettings()),
      ],
    );
    await container
        .read(goalRepositoryProvider)
        .create(
          GoalDraft.blank.copyWith(title: 'Read', targetMinutes: () => 1),
        );
    await before?.call(container);
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    await settle(tester);
    return container;
  }

  Future<int> startDirectly(ProviderContainer c) async =>
      ((await c.read(focusSessionRepositoryProvider).start(1))
              as Ok<FocusSession>)
          .value
          .id;

  Finder start() =>
      find.descendant(of: find.byType(GoalCard), matching: find.text('Start'));

  setUp(() {
    clock = FakeClock(DateTime(2026, 12, 28, 9));
    notifications = FakeNotificationService();
  });

  testWidgets('the first Start explains, then asks the system once', (
    tester,
  ) async {
    final container = await launch(tester);
    await tester.tap(start());
    await settle(tester);
    expect(find.text("Get a heads-up when time's up?"), findsOneWidget);
    await tester.tap(find.text('Yes, tell me'));
    await settle(tester);
    expect(notifications.permissionRequests, 1);
    expect(find.text('Pause'), findsOneWidget); // the session started
    expect(notifications.scheduled, isNotEmpty);

    // Asked once: the next Start goes straight in.
    clock.advance(const Duration(seconds: 20));
    await tester.tap(find.text('End session'));
    await settle(tester);
    await tester.tap(find.text('End session').last);
    await settle(tester);
    await tester.tap(find.text('Done'));
    await settle(tester);
    await tester.tap(find.text('Continue'));
    await settle(tester);
    expect(find.text("Get a heads-up when time's up?"), findsNothing);
    expect(find.text('Pause'), findsOneWidget);
    await finishApp(tester, container);
  });

  testWidgets('Not now still starts the timer and never asks the system', (
    tester,
  ) async {
    final container = await launch(tester);
    await tester.tap(start());
    await settle(tester);
    await tester.tap(find.text('Not now'));
    await settle(tester);
    expect(notifications.permissionRequests, 0);
    expect(find.text('Pause'), findsOneWidget);
    expect(container.read(sessionSupervisorProvider), isNotNull);
    await finishApp(tester, container);
  });

  testWidgets('a tap that launched the app opens the completed session', (
    tester,
  ) async {
    final container = await launch(
      tester,
      before: (c) async {
        final id = await startDirectly(c);
        notifications.pendingLaunchTap = (
          payload: focusPayload(id),
          actionId: null,
        );
        clock.advance(const Duration(minutes: 3)); // ran out while killed
      },
    );
    expect(find.text('Goal reached!'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await settle(tester);
    expect(find.text('Goal reached!'), findsNothing);
    expect(find.byType(GoalCard), findsOneWidget);
    await finishApp(tester, container);
  });

  testWidgets('a tap while the app runs opens that session', (tester) async {
    final container = await launch(tester);
    final id = await startDirectly(container);
    await settle(tester);
    notifications.tap(focusPayload(id));
    await settle(tester);
    expect(find.text('Pause'), findsOneWidget);
    // A second tap for the same session doesn't stack another screen.
    notifications.tap(focusPayload(id));
    await settle(tester);
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);
    expect(find.byType(GoalCard), findsOneWidget);
    await finishApp(tester, container);
  });

  testWidgets('Settings shows exact timing as off until it is allowed', (
    tester,
  ) async {
    final container = await launch(tester);
    await tester.tap(find.text('Settings'));
    await settle(tester);
    final off = find.text('Off: may be a few minutes late');
    await tester.scrollUntilVisible(
      off,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await settle(tester);
    expect(find.text('Exact timing'), findsOneWidget);
    await tester.tap(off);
    expect(notifications.exactSettingsOpened, 1);

    notifications.exact = true;
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await settle(tester);
    expect(off, findsNothing);
    expect(find.text('On, for the timer and reminders'), findsOneWidget);
    await finishApp(tester, container);
  });
}

/// Timers redraw every second, so screens never settle; pump instead.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 250));
  }
}
