import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/features/goals/domain/reminder_intensity.dart';
import 'package:goal_app/features/reminders/domain/budget_thinning.dart';
import 'package:goal_app/features/reminders/domain/planned_reminder.dart';
import 'package:goal_app/features/reminders/domain/quiet_hours.dart';
import 'package:goal_app/features/reminders/domain/reminder_budget.dart';
import 'package:goal_app/features/reminders/domain/zone_rules.dart';

import '../planner_fixtures.dart';

void main() {
  group('seven days without opening the app', () {
    final all = plan(snap(sampleGoals()), at('21:00'));

    test('each day has fewer reminders, and none after day 7', () {
      final counts = [
        for (var d = 1; d <= 8; d++) onDay(all, day1.addDays(d)).length,
      ];
      expect(counts, [8, 5, 3, 2, 2, 1, 0, 0]);
    });

    test('day 2 escalates and ends on a final; days 3–7 are "away"', () {
      final day2 = onDay(all, day1.addDays(1));
      expect(times(day2).first, '07:00');
      expect(times(day2).last, '22:15');
      expect(day2.last.tone, ReminderTone.finalCall);
      expect(day2.first.tone, ReminderTone.friendly);
      for (var d = 2; d <= 6; d++) {
        final day = onDay(all, day1.addDays(d));
        expect(day.every((r) => r.tone == ReminderTone.away), isTrue);
        expect(day.every((r) => r.dayNumber == d + 1), isTrue);
      }
    });

    test('day 7 has one reminder at the earliest start', () {
      final day7 = onDay(all, day1.addDays(6));
      expect(times(day7), ['07:00']);
    });
  });

  group('budgets', () {
    final crazy = [
      rGoal(1, start: '00:00', intensity: ReminderIntensity.crazy),
    ];
    const noQuiet = QuietHours(start: 0, end: 0);

    test('Android keeps a full Crazy day without thinning', () {
      final day = onDay(
        plan(
          snap([rGoal(1, start: '07:00', intensity: ReminderIntensity.crazy)]),
          at('06:00'),
        ),
        day1,
      );
      expect(day.where((r) => !r.isFinal), hasLength(91));
      final all = plan(snap(crazy, quiet: noQuiet), at('00:00'));
      expect(all.length, lessThanOrEqualTo(ReminderBudget.android.total));
      expect(onDay(all, day1).where((r) => !r.isFinal), hasLength(141));
      expect(ReminderBudget.android.total + 2, lessThan(500 ~/ 2));
    });

    test('iOS stays within 63, thins across the day, keeps the final', () {
      final all = plan(
        snap(crazy, quiet: noQuiet),
        at('00:00'),
        budget: ReminderBudget.ios,
      );
      expect(all.length, lessThanOrEqualTo(63));
      final today = onDay(all, day1);
      expect(today.where((r) => !r.isFinal), hasLength(41));
      expect(times(today).first, '00:10');
      expect(today.last.isFinal, isTrue);
      expect(hm(today[today.length - 2].at), '23:30');
      // Even spacing: gaps differ by at most one cadence step.
      final gaps = [
        for (var i = 1; i < today.length - 1; i++)
          today[i].at.difference(today[i - 1].at).inMinutes,
      ];
      expect(
        gaps.reduce((a, b) => a > b ? a : b) -
            gaps.reduce((a, b) => a < b ? a : b),
        lessThanOrEqualTo(10),
      );
    });

    test('thinEvenly keeps the first and the last', () {
      expect(thinEvenly([1, 2, 3, 4, 5, 6, 7, 8, 9], 3), [1, 5, 9]);
      expect(thinEvenly([1, 2], 5), [1, 2]);
      expect(thinEvenly([1, 2, 3], 1), [1]);
    });
  });

  group('clock and time zone changes', () {
    test('re-planning later keeps the same ids and lines (stable)', () {
      final early = plan(snap(sampleGoals()), at('08:00'));
      final later = plan(snap(sampleGoals()), at('12:10'));
      final overlap = early.where((r) => r.at.isAfter(at('12:10'))).toList();
      expect(later, overlap);
    });

    test('a clock moved back plans the earlier reminders again', () {
      final forward = plan(snap(sampleGoals()), at('14:59'));
      final back = plan(snap(sampleGoals()), at('11:00'));
      expect(hm(forward.first.at), '15:00');
      expect(hm(back.first.at), '11:15');
    });

    test('a new time zone keeps the local wall-clock times', () {
      const london = FixedOffsetZone(Duration.zero);
      final now = at('02:00', zone: london);
      final all = plan(snap([rGoal(1)]), now, zone: london);
      expect(hm(all.first.at, zone: london), '09:00');
      expect(all.first.at, DateTime.utc(2026, 12, 29, 9));
    });

    test('the date from the clock wins over a stale snapshot', () {
      final progress = {1: (done: true, minutesLeft: 0)};
      final stale = snap(
        [rGoal(1)],
        progress: progress,
        date: day1.addDays(-1),
      );
      expect(hm(plan(stale, at('08:00')).first.at), '09:00');
    });
  });
}
