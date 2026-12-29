import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/app.dart';
import 'package:goal_app/core/notifications/notification_providers.dart';
import 'package:goal_app/core/platform/system_settings.dart';
import 'package:goal_app/core/router/app_router.dart';
import 'package:goal_app/core/router/routes.dart';
import 'package:goal_app/core/settings/locale_controller.dart';
import 'package:goal_app/features/reminders/view_models/reminder_providers.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/fake_notification_service.dart';
import '../../../helpers/fake_system_settings.dart';
import '../../../helpers/pump_app.dart';

void main() {
  late FakeNotificationService notifications;
  late FakeSystemSettings system;

  Future<ProviderContainer> openSettings(
    WidgetTester tester, {
    bool enabled = true,
    String locale = 'en',
    String path = Routes.settings,
  }) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    notifications = FakeNotificationService(enabled: enabled);
    system = FakeSystemSettings();
    final container = await createTestContainer(
      notifications: notifications,
      overrides: [systemSettingsProvider.overrideWithValue(system)],
    );
    await container
        .read(localeControllerProvider.notifier)
        .select(Locale(locale));
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    await tester.pumpAndSettle();
    container.read(appRouterProvider).go(path);
    await tester.pumpAndSettle();
    return container;
  }

  Future<void> scrollTo(WidgetTester tester, Finder finder) async {
    await tester.scrollUntilVisible(
      finder,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
  }

  testWidgets('shows the master switch, quiet hours and status', (
    tester,
  ) async {
    final container = await openSettings(tester);
    await scrollTo(tester, find.text("Kaku's reminders"));
    expect(find.text('No reminders from 10:30 PM to 7:00 AM.'), findsOneWidget);
    await scrollTo(tester, find.text('Allowed'));
    // Battery, exact timing and help read as one group with one summary.
    final limited = find.text('Restricted: may delay reminders');
    await scrollTo(tester, limited);
    expect(find.text('Reminders on time'), findsOneWidget);
    expect(
      find.text('Your phone may hold reminders back. One look below fixes it.'),
      findsOneWidget,
    );
    expect(find.text('Off: may be a few minutes late'), findsOneWidget);
    expect(find.text('Reminders late or missing?'), findsOneWidget);

    await tester.tap(limited);
    expect(system.opened, ['battery']);

    await scrollTo(tester, find.text("Kaku's reminders"));
    await tester.tap(find.text("Kaku's reminders"));
    await tester.pumpAndSettle();
    final state = await tester.runAsync(
      () => container.read(reminderStoreProvider).state(),
    );
    expect(state!.masterEnabled, isFalse);
    expect(find.text('Quiet hours'), findsNothing);
    await finishApp(tester, container);
  });

  testWidgets('a test reminder is shown at once, with the buttons', (
    tester,
  ) async {
    final container = await openSettings(tester);
    await scrollTo(tester, find.text('Send a test reminder'));
    await tester.tap(find.text('Send a test reminder'));
    await tester.pumpAndSettle();
    final shown = notifications.shown[NotificationIds.reminderTest]!;
    expect(shown.title, 'Caw! Just a test.');
    expect(shown.actions.map((a) => a.label), [
      'Start',
      'In 15 min',
      'Not today',
    ]);
    expect(find.text('Sent. Check your notifications.'), findsOneWidget);
    await finishApp(tester, container);
  });

  testWidgets('notifications off: a calm note with one way to fix it', (
    tester,
  ) async {
    final container = await openSettings(tester, enabled: false);
    await scrollTo(tester, find.text("Notifications are off, so I'm quiet."));
    await tester.tap(find.text('Open settings'));
    expect(system.opened, ['notifications']);
    await finishApp(tester, container);
  });

  testWidgets('battery help: this phone first, vendor page with fallback', (
    tester,
  ) async {
    final container = await openSettings(tester, path: Routes.batteryHelp);
    expect(find.text('Your phone: Samsung'), findsOneWidget);
    expect(find.textContaining('Deep sleeping apps'), findsOneWidget);
    system.vendorPageOpens = false;
    await tester.tap(find.text("Open the phone's background settings"));
    await tester.pumpAndSettle();
    expect(system.opened, ['app']);
    expect(
      find.text("That page didn't open, so here are the app's settings."),
      findsOneWidget,
    );
    expect(find.text('Battery help'), findsOneWidget);
    await finishApp(tester, container);
  });

  testWidgets('Bangla at 200%: settings and battery help fit', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final container = await openSettings(tester, locale: 'bn');
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -4000));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    container.read(appRouterProvider).go(Routes.batteryHelp);
    await tester.pumpAndSettle();
    expect(find.text('তোমার ফোন: Samsung'), findsOneWidget);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -4000));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await finishApp(tester, container);
  });
}
