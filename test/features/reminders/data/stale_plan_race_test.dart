import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/reminders/data/reminder_engine.dart';

import '../../../helpers/db_harness.dart';
import '../../../helpers/fake_notification_service.dart';
import '../engine_harness.dart';

void main() {
  late DbHarness h;
  late FakeNotificationService plugin;
  late int read;
  late int walk;

  setUp(() async {
    h = DbHarness(today: LocalDate(2026, 12, 29));
    h.clock.set(DateTime(2026, 12, 29, 10));
    plugin = FakeNotificationService(enabled: true);
    read = await h.createGoal(title: 'Read');
    walk = await h.createGoal(title: 'Walk');
  });
  tearDown(() => h.close());

  List<(DateTime, int?)> today() =>
      scheduledReminders(plugin)
          .where((r) => r.$1.toLocal().day == 29)
          .toList();

  test(
    'snooze vs completion: the stale engine applying last re-plans',
    () async {
      final app = engineFor(h, plugin);
      final staleSeen = <bool>[];
      late ReminderEngine action;
      action = engineFor(
        h,
        plugin,
        beforeWrites: (round) async {
          if (round == 1) {
            // While the action isolate holds its old snapshot, the app
            // completes Read and re-plans: its plan is correct.
            expectOk(await h.logs.markDone(read));
            await app.replan();
            expect(today().map((r) => r.$2), isNot(contains(read)));
          } else {
            // The action's first, stale plan overwrote the app's.
            staleSeen.add(today().any((r) => r.$2 == read));
          }
        },
      );

      final snoozeEnd = h.clock.now().add(const Duration(minutes: 15));
      await action.store.snooze(snoozeEnd);
      final report = await action.replan();

      expect(staleSeen, [isTrue], reason: 'round 1 wrote the stale plan');
      expect(report.rounds, 2);
      expect(report.converged, isTrue);
      final final_ = today();
      expect(final_.map((r) => r.$2), everyElement(walk));
      expect(final_.first.$1.toLocal(), DateTime(2026, 12, 29, 10, 15));
      for (final (_, content) in plugin.scheduled.values) {
        if (content.payload?.startsWith('reminder:$read') ?? false) {
          // Only tomorrow onwards.
          continue;
        }
        expect(content.body.contains('Also waiting: Read'), isFalse);
      }
    },
  );

  test('completion vs snooze: the other order ends the same', () async {
    final action = engineFor(h, plugin);
    final app = engineFor(
      h,
      plugin,
      beforeWrites: (round) async {
        if (round != 1) return;
        await action.store.snooze(
          h.clock.now().add(const Duration(minutes: 15)),
        );
        await action.replan();
      },
    );
    expectOk(await h.logs.markDone(read));
    final report = await app.replan();
    expect(report.rounds, 2);
    final final_ = today();
    expect(final_.map((r) => r.$2), everyElement(walk));
    expect(final_.first.$1.toLocal(), DateTime(2026, 12, 29, 10, 15));
  });

  test('data that keeps changing stops after the round limit', () async {
    var minutes = 600;
    final engine = engineFor(
      h,
      plugin,
      beforeWrites: (_) async {
        minutes += 1;
        await h.db.customStatement(
          'UPDATE goals SET reminder_start_minutes = $minutes',
        );
      },
    );
    final report = await engine.replan();
    expect(report.converged, isFalse);
    expect(report.rounds, ReminderEngine.maxRounds);
  });
}
