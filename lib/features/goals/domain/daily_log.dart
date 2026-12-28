import 'package:flutter/foundation.dart';

import '../../../core/time/local_date.dart';

enum LogStatus {
  pending,
  completed,
  missed;

  static LogStatus fromKey(String key) => values.byName(key);
}

enum CompletionMethod {
  timer,
  manual;

  static CompletionMethod? fromKey(String? key) =>
      key == null ? null : values.byName(key);
}

/// One goal on one day.
@immutable
final class DailyLog {
  const DailyLog({
    required this.id,
    required this.goalId,
    required this.date,
    required this.targetMinutes,
    required this.completedMinutes,
    required this.status,
    required this.completionMethod,
    required this.completedAt,
  });

  final int id;
  final int goalId;
  final LocalDate date;

  /// The goal's target on this day, frozen when the row was created.
  final int targetMinutes;

  /// Real tracked minutes only; manual completion leaves it unchanged.
  final int completedMinutes;
  final LogStatus status;
  final CompletionMethod? completionMethod;

  /// UTC.
  final DateTime? completedAt;

  bool get isCompleted => status == LogStatus.completed;

  /// Progress for display: a completed day is always full.
  double get progress => isCompleted
      ? 1
      : (completedMinutes / targetMinutes).clamp(0.0, 1.0).toDouble();

  /// Only manual completions can be undone, and only on their own day.
  bool canUndoOn(LocalDate today) =>
      isCompleted &&
      completionMethod == CompletionMethod.manual &&
      date == today;
}
