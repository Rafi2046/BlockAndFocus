import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/database/app_database.dart';
import 'package:goal_app/core/notifications/notification_service.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/reminders/data/reminder_payload.dart';
import 'package:goal_app/features/reminders/data/reminder_renderer.dart';

import '../../../helpers/db_harness.dart';
import '../../../helpers/fake_notification_service.dart';
import '../engine_harness.dart';

void main() {
  late DbHarness h;
  late FakeNotificationService service;

  setUp(() async {
    h = DbHarness(today: LocalDate(2026, 12, 29));
    // 08:00 local, before the goals' 09:00 start.
    h.clock.set(DateTime(2026, 12, 29, 8));
    service = FakeNotificationService(enabled: true);
  });
  tearDown(() => h.close());

  test(
    'schedules reminders with actions; a second run changes nothing',
    () async {
      await h.createGoal(title: 'Read');
      final engine = engineFor(h, service);
      final first = await engine.replan();
      expect(first.converged, isTrue);
      expect(first.reminders, greaterThan(10));
      expect(first.stats.scheduled, first.reminders);
      final content = service.scheduled.values.first.$2;
      expect(content.channel.id, ReminderRenderer.channelId);
      expect(content.title, 'Caw! Read is still waiting.');
      expect(content.body, 'Read · 20 min left');
      expect(content.actions.map((a) => (a.id, a.opensApp)), [
        ('start', true),
        ('snooze', false),
        ('mute', false),
      ]);
      expect(content.timeoutAfter, const Duration(minutes: 46));

      final second = await engine.replan();
      expect((second.stats.scheduled, second.stats.cancelled), (0, 0));
      final log = await h.db.select(h.db.reminderLog).get();
      expect(log, hasLength(first.reminders));
    },
  );

  test(
    'marking done removes its reminders and its notification in the tray',
    () async {
      final read = await h.createGoal(title: 'Read');
      final walk = await h.createGoal(title: 'Walk');
      final engine = engineFor(h, service);
      await engine.replan();
      h.clock.set(DateTime(2026, 12, 29, 9, 1));
      service.deliverDue(h.clock.now().toUtc());
      expect(service.shown, isNotEmpty);

      expectOk(await h.logs.markDone(read));
      await engine.replan();
      expect(
        service.shown,
        isEmpty,
        reason: 'the 09:00 reminder led with Read',
      );
      final todays = scheduledReminders(service)
          .where((r) => r.$1.toLocal().day == 29)
          .map((r) => r.$2);
      expect(todays, isNot(contains(read)));
      expect(todays, contains(walk));
      // Tomorrow it's back.
      expect(leads(service), contains(read));
      final today = service.scheduled.values
          .where((e) => e.$1.toLocal().day == 29)
          .map((e) => e.$2.body);
      expect(today.every((b) => !b.contains('Read')), isTrue);
    },
  );

  test(
    'a goal with reminders off and the master switch are respected',
    () async {
      final id = await h.createGoal(title: 'Read');
      final engine = engineFor(h, service);
      await (h.db.update(h.db.goals)..where((g) => g.id.equals(id))).write(
        const GoalsCompanion(remindersEnabled: Value(false)),
      );
      await engine.replan();
      expect(scheduledReminders(service), isEmpty);

      await (h.db.update(h.db.goals)..where((g) => g.id.equals(id))).write(
        const GoalsCompanion(remindersEnabled: Value(true)),
      );
      await engine.replan();
      expect(scheduledReminders(service), isNotEmpty);

      await engine.store.setMaster(false);
      final off = await engine.replan();
      expect(off.reminders, 0);
      expect(scheduledReminders(service), isEmpty);
    },
  );

  test('leaves the focus timer and other ids alone', () async {
    await h.createGoal();
    final dummy = NotificationContent(
      channel: const NotificationChannelInfo(
        id: 'x',
        name: 'x',
        description: 'x',
      ),
      title: 't',
      body: 'b',
      payload: ReminderPayload.test,
    );
    await service.scheduleAt(1, DateTime.utc(2027), dummy);
    await engineFor(h, service).replan();
    expect(service.scheduled.containsKey(1), isTrue);
  });
}
