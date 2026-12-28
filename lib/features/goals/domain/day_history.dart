import 'package:flutter/foundation.dart';

import '../../../core/time/local_date.dart';
import 'daily_log.dart';
import 'goal.dart';

/// What one calendar day looked like for a goal.
enum DayStatus {
  completed,
  missed,
  pending,

  /// Not one of the goal's repeat days.
  restDay,

  /// Before the goal existed.
  beforeStart,

  /// Scheduled, but no record (e.g. while archived).
  noRecord,
}

@immutable
final class DayEntry {
  const DayEntry(this.date, this.status);

  final LocalDate date;
  final DayStatus status;
}

/// The [days] days ending with [today], oldest first. A stored log always
/// wins; otherwise the day is explained from the goal's current settings.
List<DayEntry> dayHistory(
  Goal goal,
  List<DailyLog> logs,
  LocalDate today, {
  int days = 7,
}) {
  final byDate = {for (final log in logs) log.date: log};
  return [
    for (var offset = days - 1; offset >= 0; offset--)
      _entry(goal, byDate, today.addDays(-offset)),
  ];
}

DayEntry _entry(Goal goal, Map<LocalDate, DailyLog> byDate, LocalDate date) {
  final log = byDate[date];
  final DayStatus status;
  if (log != null) {
    status = switch (log.status) {
      LogStatus.completed => DayStatus.completed,
      LogStatus.missed => DayStatus.missed,
      LogStatus.pending => DayStatus.pending,
    };
  } else if (date.isBefore(goal.startDate)) {
    status = DayStatus.beforeStart;
  } else if (!goal.repeatDays.contains(date.weekday)) {
    status = DayStatus.restDay;
  } else {
    status = DayStatus.noRecord;
  }
  return DayEntry(date, status);
}
