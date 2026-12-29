import '../../../core/database/app_database.dart';
import '../domain/daily_log.dart';
import '../domain/goal.dart';
import '../domain/goal_color.dart';
import '../domain/goal_icon.dart';
import '../domain/goal_reminder.dart';
import '../domain/reminder_intensity.dart';
import '../domain/weekday_set.dart';

extension GoalRowMapper on GoalRow {
  Goal toDomain() => Goal(
    id: id,
    title: title,
    icon: GoalIcon.fromKey(iconKey),
    color: GoalColor.fromKey(colorKey),
    targetMinutes: targetMinutes,
    repeatDays: WeekdaySet.fromMask(repeatDays),
    startDate: startDate,
    historyThrough: historyThrough,
    reminder: GoalReminder(
      enabled: remindersEnabled,
      startMinutes: reminderStartMinutes,
      intensity: ReminderIntensity.fromKey(reminderIntensity),
    ),
    archivedAt: archivedAt,
    deletedAt: deletedAt,
    createdAt: createdAt,
    updatedAt: updatedAt,
  );
}

extension DailyLogRowMapper on DailyLogRow {
  DailyLog toDomain() => DailyLog(
    id: id,
    goalId: goalId,
    date: date,
    targetMinutes: targetMinutes,
    completedSeconds: completedSeconds,
    status: LogStatus.fromKey(status),
    completionMethod: CompletionMethod.fromKey(completionMethod),
    completedAt: completedAt,
  );
}
