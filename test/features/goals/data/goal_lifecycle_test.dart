import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/error/failure.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/goals/domain/daily_log.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:goal_app/features/goals/domain/weekday_set.dart';

import '../../../helpers/db_harness.dart';

void main() {
  late DbHarness h;
  final monday = LocalDate(2026, 12, 28);

  setUp(() => h = DbHarness(today: monday));
  tearDown(() => h.close());

  Future<GoalDraft> draftOf(int id) async =>
      GoalDraft.fromGoal(await h.goal(id));

  group('edit', () {
    test('a new target applies to today only while today is pending', () async {
      final done = await h.createGoal(title: 'Done');
      final open = await h.createGoal(title: 'Open');
      expectOk(await h.logs.markDone(done));
      for (final id in [done, open]) {
        final draft = (await draftOf(id)).copyWith(targetMinutes: () => 45);
        expectOk(await h.goals.update(id, draft));
      }
      expect((await h.logsOf(done))[monday]!.targetMinutes, 20);
      expect((await h.logsOf(open))[monday]!.targetMinutes, 45);

      h.advanceDays(1);
      await h.sync();
      expect((await h.logsOf(done))[h.today]!.targetMinutes, 45);
      expect((await h.logsOf(open))[monday]!.targetMinutes, 45);
    });

    test('past days keep the old schedule and target', () async {
      final id = await h.createGoal();
      h.advanceDays(3); // Thursday
      final draft = (await draftOf(id)).copyWith(
        targetMinutes: () => 60,
        repeatDays: WeekdaySet.of([DateTime.monday]),
      );
      expectOk(await h.goals.update(id, draft));
      final logs = await h.logsOf(id);
      expect(await h.statuses(id), {
        '2026-12-28': 'missed',
        '2026-12-29': 'missed',
        '2026-12-30': 'missed',
      });
      expect(logs.values.every((l) => l.targetMinutes == 20), isTrue);
    });

    test(
      'removing today drops a pending row but keeps a completed one',
      () async {
        final open = await h.createGoal(title: 'Open');
        final done = await h.createGoal(title: 'Done');
        expectOk(await h.logs.markDone(done));
        for (final id in [open, done]) {
          final draft = (await draftOf(id))
              .copyWith(repeatDays: WeekdaySet.of([DateTime.friday]));
          expectOk(await h.goals.update(id, draft));
        }
        expect(await h.statuses(open), isEmpty);
        expect(await h.statuses(done), {'2026-12-28': 'completed'});
      },
    );

    test(
      'recorded minutes meeting a lowered target complete by timer',
      () async {
        final id = await h.createGoal(minutes: 30);
        await h.recordMinutes(id, monday, 12);
        final lower = (await draftOf(id)).copyWith(targetMinutes: () => 10);
        expectOk(await h.goals.update(id, lower));
        final log = (await h.logsOf(id))[monday]!;
        expect(log.status, LogStatus.completed);
        expect(log.completionMethod, CompletionMethod.timer);
        expect(log.completedSeconds, 12 * 60);
        expect(log.completedAt!.isUtc, isTrue);
      },
    );

    test('an invalid draft or unknown goal writes nothing', () async {
      final id = await h.createGoal();
      final bad = (await draftOf(id)).copyWith(title: ' ');
      final invalid = await h.goals.update(id, bad);
      expect((invalid as Err).failure, isA<ValidationFailure>());
      final missing = await h.goals.update(99, await draftOf(id));
      expect((missing as Err).failure, isA<NotFoundFailure>());
      expect((await h.goal(id)).title, 'Read');
    });
  });

  group('archive and restore', () {
    test('archived days never become missed', () async {
      final id = await h.createGoal();
      expectOk(await h.goals.archive(id)); // Monday
      expect(await h.statuses(id), isEmpty);
      h.advanceDays(4); // Friday
      await h.sync();
      expect(await h.statuses(id), isEmpty);

      expectOk(await h.goals.restore(id));
      expect(await h.statuses(id), {'2027-01-01': 'pending'});
      h.advanceDays(1);
      await h.sync();
      expect(await h.statuses(id), {
        '2027-01-01': 'missed',
        '2027-01-02': 'pending',
      });
    });

    test('archive backfills first with the active schedule', () async {
      final id = await h.createGoal();
      h.advanceDays(2);
      expectOk(await h.goals.archive(id));
      expect(await h.statuses(id), {
        '2026-12-28': 'missed',
        '2026-12-29': 'missed',
      });
    });

    test('same-day archive and restore keeps a completed day', () async {
      final done = await h.createGoal(title: 'Done');
      final open = await h.createGoal(title: 'Open');
      expectOk(await h.logs.markDone(done));
      for (final id in [done, open]) {
        expectOk(await h.goals.archive(id));
      }
      expect(await h.statuses(done), {'2026-12-28': 'completed'});
      expect(await h.statuses(open), isEmpty);
      for (final id in [done, open]) {
        expectOk(await h.goals.restore(id));
      }
      expect(await h.statuses(done), {'2026-12-28': 'completed'});
      expect(await h.statuses(open), {'2026-12-28': 'pending'});
    });

    test(
      'a pending day with recorded minutes is kept, then closed as missed',
      () async {
        final id = await h.createGoal();
        await h.recordMinutes(id, monday, 5);
        expectOk(await h.goals.archive(id));
        h.advanceDays(3);
        expectOk(await h.goals.restore(id));
        final logs = await h.logsOf(id);
        expect(logs[monday]!.status, LogStatus.missed);
        expect(logs[monday]!.completedSeconds, 5 * 60);
      },
    );
  });

  test('delete hides the goal but keeps its history', () async {
    final id = await h.createGoal();
    h.advanceDays(2);
    expectOk(await h.goals.delete(id));
    expect(await h.goals.watchActive().first, isEmpty);
    expect(await h.goals.watchArchived().first, isEmpty);
    expect(await h.goals.watchGoal(id).first, isNull);
    h.advanceDays(5);
    await h.sync();
    expect(await h.statuses(id), {
      '2026-12-28': 'missed',
      '2026-12-29': 'missed',
    });
  });
}
