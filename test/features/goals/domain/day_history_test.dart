import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/goals/domain/daily_log.dart';
import 'package:goal_app/features/goals/domain/day_history.dart';
import 'package:goal_app/features/goals/domain/weekday_set.dart';

import '../../../helpers/goal_fixtures.dart';

void main() {
  // Monday 2026-12-28.
  final today = LocalDate(2026, 12, 28);

  test('seven days oldest first, each explained', () {
    final goal = testGoal(
      startDate: LocalDate(2026, 12, 23),
      repeatDays: WeekdaySet.workdays,
    );
    final logs = [
      testLog(date: LocalDate(2026, 12, 23), status: LogStatus.completed),
      testLog(date: LocalDate(2026, 12, 24), status: LogStatus.missed),
      testLog(date: today),
    ];
    final days = dayHistory(goal, logs, today);
    expect(days.map((d) => d.date.day), [22, 23, 24, 25, 26, 27, 28]);
    expect(days.map((d) => d.status), [
      DayStatus.beforeStart,
      DayStatus.completed,
      DayStatus.missed,
      DayStatus.noRecord, // Friday, scheduled, nothing stored
      DayStatus.restDay, // Saturday
      DayStatus.restDay, // Sunday
      DayStatus.pending,
    ]);
  });

  test('a stored log wins over the current schedule', () {
    // Saturday was scheduled when the log was written; it no longer is.
    final goal = testGoal(repeatDays: WeekdaySet.workdays);
    final saturday = LocalDate(2026, 12, 26);
    final days = dayHistory(goal, [
      testLog(date: saturday, status: LogStatus.completed),
    ], today);
    expect(days[4].status, DayStatus.completed);
  });
}
