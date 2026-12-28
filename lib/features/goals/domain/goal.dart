import 'package:flutter/foundation.dart';

import '../../../core/time/local_date.dart';
import 'goal_color.dart';
import 'goal_icon.dart';
import 'reminder_intensity.dart';
import 'weekday_set.dart';

@immutable
final class Goal {
  const Goal({
    required this.id,
    required this.title,
    required this.icon,
    required this.color,
    required this.targetMinutes,
    required this.repeatDays,
    required this.startDate,
    required this.historyThrough,
    required this.reminderStartMinutes,
    required this.reminderIntensity,
    required this.archivedAt,
    required this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });

  final int id;
  final String title;
  final GoalIcon icon;
  final GoalColor color;
  final int targetMinutes;
  final WeekdaySet repeatDays;
  final LocalDate startDate;

  /// The last day already backfilled; null before the first backfill.
  final LocalDate? historyThrough;
  final int reminderStartMinutes;
  final ReminderIntensity reminderIntensity;
  final DateTime? archivedAt;
  final DateTime? deletedAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  bool get isArchived => archivedAt != null;
  bool get isDeleted => deletedAt != null;
  bool get isActive => !isArchived && !isDeleted;

  /// Whether the schedule includes [date]. Ignores archive and delete.
  bool isScheduledOn(LocalDate date) =>
      !date.isBefore(startDate) && repeatDays.contains(date.weekday);

  /// The first scheduled day after [date], within the next week.
  LocalDate? nextScheduledAfter(LocalDate date) {
    for (var offset = 1; offset <= 7; offset++) {
      final candidate = date.addDays(offset);
      if (isScheduledOn(candidate)) return candidate;
    }
    return null;
  }
}
