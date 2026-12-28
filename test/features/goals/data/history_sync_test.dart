import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/goals/domain/daily_log.dart';
import 'package:goal_app/features/goals/domain/weekday_set.dart';

import '../../../helpers/db_harness.dart';

void main() {
  late DbHarness h;
  final monday = LocalDate(2026, 12, 28);

  setUp(() => h = DbHarness(today: monday));
  tearDown(() => h.close());

  test('a goal created today gets a pending row and no backfill', () async {
    final id = await h.createGoal();
    expect(await h.statuses(id), {'2026-12-28': 'pending'});
    expect((await h.goal(id)).historyThrough, monday.addDays(-1));
    expect((await h.goal(id)).startDate, monday);
  });

  test('a week away backfills every scheduled day once', () async {
    final id = await h.createGoal();
    h.advanceDays(7);
    await h.sync();
    final once = await h.statuses(id);
    expect(once.length, 8);
    expect(once.values.where((s) => s == 'missed').length, 7);
    expect(once['2027-01-04'], 'pending');

    await h.sync();
    await h.sync();
    expect(await h.statuses(id), once);
    expect((await h.goal(id)).historyThrough, LocalDate(2027, 1, 3));
  });

  test('only scheduled days are backfilled, never before the start', () async {
    final id = await h.createGoal(
      days: WeekdaySet.of([DateTime.monday, DateTime.wednesday]),
    );
    h.advanceDays(9); // Wednesday 2027-01-06
    await h.sync();
    expect(await h.statuses(id), {
      '2026-12-28': 'missed',
      '2026-12-30': 'missed',
      '2027-01-04': 'missed',
      '2027-01-06': 'pending',
    });
  });

  test('completed days stay completed through backfill', () async {
    final id = await h.createGoal();
    expectOk(await h.logs.markDone(id));
    h.advanceDays(2);
    await h.sync();
    expect(await h.statuses(id), {
      '2026-12-28': 'completed',
      '2026-12-29': 'missed',
      '2026-12-30': 'pending',
    });
  });

  group('clock moved forward, then corrected', () {
    test('a one-month jump leaves no false missed days', () async {
      final id = await h.createGoal();
      h.advanceDays(30);
      await h.sync();
      expect((await h.statuses(id)).length, 31);

      h.goTo(monday);
      await h.sync();
      expect(await h.statuses(id), {'2026-12-28': 'pending'});
      expect((await h.goal(id)).historyThrough, monday.addDays(-1));

      // The real next day then backfills normally.
      h.advanceDays(1);
      await h.sync();
      expect(await h.statuses(id), {
        '2026-12-28': 'missed',
        '2026-12-29': 'pending',
      });
    });

    test(
      'completed rows and recorded minutes survive the correction',
      () async {
        final id = await h.createGoal();
        h.advanceDays(10);
        await h.sync();
        final future = h.today;
        expectOk(await h.logs.markDone(id));
        await h.recordMinutes(id, future.addDays(-1), 7);

        h.goTo(monday);
        await h.sync();
        final logs = await h.logsOf(id);
        expect(logs[future]!.status, LogStatus.completed);
        expect(logs[future.addDays(-1)]!.completedSeconds, 7 * 60);
        expect(logs[future.addDays(-2)], isNull);
        expect(logs[monday]!.status, LogStatus.pending);
      },
    );

    test('westward travel that repeats a date', () async {
      final id = await h.createGoal();
      h.advanceDays(2); // Wednesday: Mon and Tue missed
      await h.sync();
      expect(await h.statuses(id), {
        '2026-12-28': 'missed',
        '2026-12-29': 'missed',
        '2026-12-30': 'pending',
      });

      h.goTo(LocalDate(2026, 12, 29)); // Tuesday again
      await h.sync();
      expect(await h.statuses(id), {
        '2026-12-28': 'missed',
        '2026-12-29': 'pending',
      });
      expect((await h.goal(id)).historyThrough, monday);

      expectOk(await h.logs.markDone(id));
      h.goTo(LocalDate(2026, 12, 30));
      await h.sync();
      expect(await h.statuses(id), {
        '2026-12-28': 'missed',
        '2026-12-29': 'completed',
        '2026-12-30': 'pending',
      });
    });
  });
}
