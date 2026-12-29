import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/app.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/features/focus/view_models/session_supervisor.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:goal_app/features/today/widgets/goal_card.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_clock.dart';
import '../../helpers/fake_notification_service.dart';
import '../../helpers/pump_app.dart';

void main() {
  Future<ProviderContainer> openToday(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final container = await createTestContainer(
      notifications: FakeNotificationService(enabled: true),
      overrides: [
        clockProvider.overrideWithValue(FakeClock(DateTime(2026, 12, 28, 9))),
      ],
    );
    final goals = container.read(goalRepositoryProvider);
    await goals.create(GoalDraft.blank.copyWith(title: 'Read'));
    await goals.create(GoalDraft.blank.copyWith(title: 'Walk'));
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    await settle(tester);
    return container;
  }

  // The focal goal has a labelled Start; quiet rows have an icon button
  // with a Start tooltip.
  Finder startOn(String title) {
    final card = find.ancestor(
      of: find.text(title),
      matching: find.byType(GoalCard),
    );
    final label = find.descendant(of: card, matching: find.text('Start'));
    return label.evaluate().isNotEmpty
        ? label
        : find.descendant(of: card, matching: find.byTooltip('Start'));
  }

  testWidgets('Start opens the focus view; leaving shows the mini bar', (
    tester,
  ) async {
    final container = await openToday(tester);
    await tester.tap(startOn('Read'));
    await settle(tester);
    expect(find.text('Pause'), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);

    await tester.tap(find.byTooltip('Close'));
    await settle(tester);
    expect(find.byType(NavigationBar), findsOneWidget);
    final miniBar = find.bySemanticsLabel(RegExp('Open focus session: Read'));
    // On Today the focal block shows the session, so no mini bar there.
    expect(find.text('Back to session'), findsOneWidget);
    expect(miniBar, findsNothing);

    // Elsewhere it does.
    await tester.tap(find.text('Settings'));
    await settle(tester);
    expect(miniBar, findsOneWidget);

    // The mini bar pauses without opening the focus view.
    await tester.tap(find.byTooltip('Pause'));
    await settle(tester);
    expect(container.read(sessionSupervisorProvider)?.isPaused, isTrue);
    await finishApp(tester, container);
  });

  testWidgets('starting another goal offers to go back or switch', (
    tester,
  ) async {
    final container = await openToday(tester);
    await tester.tap(startOn('Read'));
    await settle(tester);
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);

    await tester.tap(startOn('Walk'));
    await settle(tester);
    expect(find.text('A session is already running'), findsOneWidget);
    await tester.tap(find.text('Go back to it'));
    await settle(tester);
    expect(find.text('Read'), findsOneWidget); // focus view of Read
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);

    await tester.tap(startOn('Walk'));
    await settle(tester);
    await tester.tap(find.text('End it and start this'));
    await settle(tester);
    expect(find.text('Walk'), findsOneWidget);
    // Goals were created in order: Read is 1, Walk is 2.
    expect(container.read(sessionSupervisorProvider)?.goalId, 2);
    await finishApp(tester, container);
  });

  testWidgets('archiving during the session explains why it cannot', (
    tester,
  ) async {
    final container = await openToday(tester);
    await tester.tap(startOn('Read'));
    await settle(tester);
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);

    await tester.tap(find.text('Read').first); // the card, not the mini bar
    await settle(tester);
    await tester.tap(find.text('Archive'));
    await settle(tester);
    expect(find.text('Finish or end the focus session first.'), findsOneWidget);
    await finishApp(tester, container);
  });
}

/// Timers redraw every second, so screens never settle; pump instead.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 250));
  }
}
