import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/goals/domain/daily_log.dart';
import 'package:goal_app/features/goals/domain/goal.dart';
import 'package:goal_app/features/goals/domain/goal_color.dart';
import 'package:goal_app/features/goals/domain/goal_icon.dart';
import 'package:goal_app/features/goals/domain/reminder_intensity.dart';
import 'package:goal_app/features/goals/domain/weekday_set.dart';

Goal testGoal({
  int id = 1,
  String title = 'Read',
  int targetMinutes = 20,
  WeekdaySet repeatDays = WeekdaySet.everyDay,
  LocalDate? startDate,
}) {
  final created = DateTime.utc(2026, 12, 1);
  return Goal(
    id: id,
    title: title,
    icon: GoalIcon.book,
    color: GoalColor.honey,
    targetMinutes: targetMinutes,
    repeatDays: repeatDays,
    startDate: startDate ?? LocalDate(2026, 12, 1),
    historyThrough: null,
    reminderStartMinutes: 540,
    reminderIntensity: ReminderIntensity.normal,
    archivedAt: null,
    deletedAt: null,
    createdAt: created,
    updatedAt: created,
  );
}

DailyLog testLog({
  LocalDate? date,
  int targetMinutes = 20,
  int completedMinutes = 0,
  LogStatus status = LogStatus.pending,
  CompletionMethod? method,
}) {
  return DailyLog(
    id: 1,
    goalId: 1,
    date: date ?? LocalDate(2026, 12, 28),
    targetMinutes: targetMinutes,
    completedMinutes: completedMinutes,
    status: status,
    completionMethod: method,
    completedAt: null,
  );
}
