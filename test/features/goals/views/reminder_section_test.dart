import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/app.dart';
import 'package:goal_app/core/platform/system_settings.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/reminder_intensity.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/fake_clock.dart';
import '../../../helpers/fake_notification_service.dart';
import '../../../helpers/fake_system_settings.dart';
import '../../../helpers/pump_app.dart';
import 'goal_editor_screen_test.dart' show AppAddGoalFinder;

void main() {
  late FakeNotificationService notifications;

  Future<ProviderContainer> openEditor(
    WidgetTester tester, {
    bool enabled = true,
    bool exact = false,
  }) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    notifications = FakeNotificationService(enabled: enabled, exact: exact);
    final container = await createTestContainer(
      notifications: notifications,
      overrides: [
        clockProvider.overrideWithValue(FakeClock(DateTime(2026, 12, 28, 9))),
        systemSettingsProvider.overrideWithValue(FakeSystemSettings()),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byType(AppAddGoalFinder.button));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(AppAddGoalFinder.button));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Walk');
    await tester.ensureVisible(find.text('Remind me'));
    await tester.pumpAndSettle();
    return container;
  }

  Future<void> tapCrazy(WidgetTester tester) async {
    await tester.ensureVisible(find.text('Crazy'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Crazy'));
    await tester.pumpAndSettle();
  }

  Future<ReminderIntensity> saveAndRead(
    WidgetTester tester,
    ProviderContainer container,
  ) async {
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    final goals = await tester.runAsync(
      () => container.read(goalRepositoryProvider).watchActive().first,
    );
    return goals!.single.reminder.intensity;
  }

  testWidgets('reminders are on at Normal from 09:00 by default', (
    tester,
  ) async {
    final container = await openEditor(tester);
    expect(find.text('Kaku keeps at it until it\'s done.'), findsOneWidget);
    expect(find.text('9:00 AM'), findsOneWidget);
    expect(find.text('Every 45 minutes'), findsOneWidget);
    expect(await saveAndRead(tester, container), ReminderIntensity.normal);
    await finishApp(tester, container);
  });

  testWidgets('Crazy without precise alerts explains the delay; can go on', (
    tester,
  ) async {
    final container = await openEditor(tester);
    await tapCrazy(tester);
    expect(find.text('Every 10 minutes?'), findsOneWidget);
    expect(find.textContaining('30–60 minutes late'), findsOneWidget);
    expect(find.text('9:10 AM'), findsOneWidget);
    await tester.tap(find.text('Turn on precise alerts'));
    await tester.pump();
    expect(notifications.exactSettingsOpened, 1);
    await tester.tap(find.text('Continue without'));
    await tester.pumpAndSettle();
    expect(await saveAndRead(tester, container), ReminderIntensity.crazy);
    await finishApp(tester, container);
  });

  testWidgets('Crazy with precise alerts just confirms; Never mind keeps', (
    tester,
  ) async {
    final container = await openEditor(tester, exact: true);
    await tapCrazy(tester);
    expect(find.textContaining('30–60 minutes late'), findsNothing);
    await tester.tap(find.text('Never mind'));
    await tester.pumpAndSettle();
    await tapCrazy(tester);
    expect(find.text('Yes, Crazy it is'), findsOneWidget);
    await tester.tap(find.text('Never mind'));
    await tester.pumpAndSettle();
    expect(await saveAndRead(tester, container), ReminderIntensity.normal);
    await finishApp(tester, container);
  });

  testWidgets('switching off hides the details; denied shows a calm note', (
    tester,
  ) async {
    final container = await openEditor(tester, enabled: false);
    expect(find.text('Notifications are off, so I\'m quiet.'), findsOneWidget);
    await tester.ensureVisible(find.byType(Switch));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    expect(find.text('How often'), findsNothing);
    await finishApp(tester, container);
  });
}
