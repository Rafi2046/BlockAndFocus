import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/notifications/notification_providers.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/reminders/data/reminder_actions.dart';
import 'package:goal_app/features/reminders/data/reminder_engine.dart';
import 'package:goal_app/features/reminders/data/reminder_payload.dart';
import 'package:goal_app/features/reminders/view_models/reminder_taps.dart';

import '../../../helpers/db_harness.dart';
import '../../../helpers/fake_notification_service.dart';
import '../engine_harness.dart';

void main() {
  late DbHarness h;
  late FakeNotificationService plugin;
  late ReminderEngine engine;
  late ReminderActions actions;
  late int read;
  late int walk;

  setUp(() async {
    h = DbHarness(today: LocalDate(2026, 12, 29));
    h.clock.set(DateTime(2026, 12, 29, 10));
    plugin = FakeNotificationService(enabled: true);
    engine = engineFor(h, plugin);
    actions = ReminderActions(engine: engine, clock: h.clock, source: 'test');
    read = await h.createGoal(title: 'Read');
    walk = await h.createGoal(title: 'Walk');
    await engine.replan();
  });
  tearDown(() => h.close());

  List<(DateTime, int?)> today() =>
      scheduledReminders(plugin)
          .where((r) => r.$1.toLocal().day == 29)
          .toList();

  test('snooze pauses the whole stream for 15 minutes', () async {
    final tap = (
      payload: ReminderPayload.encode(read, null),
      actionId: 'snooze',
    );
    expect(await actions.handle(tap), isTrue);
    final state = await engine.store.state();
    expect(state.snoozedUntil!.toLocal(), DateTime(2026, 12, 29, 10, 15));
    expect(state.lastAction, 'snooze@test');
    expect(today().first.$1.toLocal(), DateTime(2026, 12, 29, 10, 15));
    // Same intensity and start: the older goal leads, the other is named.
    expect(today().map((r) => r.$2).toSet(), {read});
    final body = plugin.scheduled.values.first.$2.body;
    expect(body, contains('Also waiting: Walk'));
  });

  test('"not today" mutes only that goal; the others continue', () async {
    final tap = (payload: ReminderPayload.encode(read, null), actionId: 'mute');
    expect(await actions.handle(tap), isTrue);
    expect(await actions.handle(tap), isTrue, reason: 'a double tap is fine');
    expect(await h.db.select(h.db.reminderMutes).get(), hasLength(1));
    expect(today().map((r) => r.$2).toSet(), {walk});
    // Not marked done.
    expect((await h.logOn(read, h.today)).status.name, 'pending');
  });

  test('a stale reminder for a deleted or done goal is harmless', () async {
    expectOk(await h.logs.markDone(walk));
    expectOk(await h.goals.delete(read));
    for (final goal in [read, walk]) {
      final tap = (
        payload: ReminderPayload.encode(goal, null),
        actionId: 'mute',
      );
      expect(await actions.handle(tap), isTrue);
    }
    expect(today(), isEmpty);
  });

  test('unknown actions and payloads are ignored', () async {
    expect(await actions.handle((payload: 'focus:1', actionId: null)), isFalse);
    expect(await actions.handle((payload: 'x', actionId: 'mute')), isFalse);
    final test = ReminderPayload.test;
    expect(await actions.handle((payload: test, actionId: 'snooze')), isFalse);
    expect((await engine.store.state()).snoozedUntil, isNull);
    expect((await engine.store.state()).lastAction, isNull);
  });

  test('"start" becomes a start request, from a tap or the launch', () async {
    final service = FakeNotificationService()
      ..pendingLaunchTap = (
        payload: ReminderPayload.encode(7, null),
        actionId: 'start',
      );
    final container = ProviderContainer(
      overrides: [notificationServiceProvider.overrideWithValue(service)],
    );
    addTearDown(container.dispose);
    container.listen(reminderTapsProvider, (_, _) {});
    await pumpEventQueue();
    final launched = container.read(reminderTapsProvider)!;
    expect(launched.goalId, 7);
    container.read(reminderTapsProvider.notifier).consume(launched.serial);
    expect(container.read(reminderTapsProvider), isNull);

    service.tap(ReminderPayload.encode(walk, null));
    await pumpEventQueue();
    expect(container.read(reminderTapsProvider), isNull, reason: 'body tap');
    service.tap(ReminderPayload.encode(walk, null), actionId: 'start');
    await pumpEventQueue();
    expect(container.read(reminderTapsProvider)!.goalId, walk);
  });
}
