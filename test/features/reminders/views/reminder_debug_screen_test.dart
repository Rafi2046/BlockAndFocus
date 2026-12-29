import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/app.dart';
import 'package:goal_app/core/platform/system_settings.dart';
import 'package:goal_app/core/router/app_router.dart';
import 'package:goal_app/core/router/routes.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:goal_app/features/reminders/view_models/reminder_providers.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/fake_clock.dart';
import '../../../helpers/fake_notification_service.dart';
import '../../../helpers/fake_system_settings.dart';
import '../../../helpers/pump_app.dart';

void main() {
  testWidgets('shows the plan, the plugin mismatch, and fixes it', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final notifications = FakeNotificationService(enabled: true);
    final container = await createTestContainer(
      notifications: notifications,
      overrides: [
        clockProvider.overrideWithValue(FakeClock(DateTime(2026, 12, 29, 8))),
        systemSettingsProvider.overrideWithValue(FakeSystemSettings()),
      ],
    );
    await tester.runAsync(
      () => container
          .read(goalRepositoryProvider)
          .create(GoalDraft.blank.copyWith(title: 'Read')),
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).push(Routes.debugReminders);
    await tester.pumpAndSettle();

    expect(find.text('Reminders (debug)'), findsOneWidget);
    expect(find.text('true', skipOffstage: false), findsWidgets);
    expect(find.textContaining('missing 40'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.textContaining('Day 1 ('),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('friendly.'), findsWidgets);
    await tester.scrollUntilVisible(
      find.text('Re-plan'),
      -300,
      scrollable: find.byType(Scrollable).first,
    );

    await tester.ensureVisible(find.text('Re-plan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Re-plan'));
    await tester.pumpAndSettle();
    expect(find.textContaining('missing'), findsNothing);
    expect(notifications.scheduled, isNotEmpty);

    await tester.tap(find.text('Fast intervals'));
    await tester.pumpAndSettle();
    final state = await tester.runAsync(
      () => container.read(reminderStoreProvider).state(),
    );
    expect(state!.fastIntervals, isTrue);
    await finishApp(tester, container);
  });
}
