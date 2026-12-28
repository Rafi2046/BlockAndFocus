import 'package:flutter/foundation.dart';

import '../../../core/time/local_date.dart';
import '../../goals/domain/daily_log.dart';
import '../../goals/domain/goal.dart';

/// A goal scheduled today with today's log.
@immutable
final class TodayItem {
  const TodayItem(this.goal, this.log);

  final Goal goal;

  /// Null only for the moment between creating a goal and syncing its row.
  final DailyLog? log;

  bool get isDone => log?.isCompleted ?? false;
}

/// Everything the Today screen shows.
@immutable
final class TodayState {
  const TodayState({
    required this.date,
    required this.items,
    required this.notToday,
  });

  final LocalDate date;

  /// Goals scheduled today, in creation order.
  final List<TodayItem> items;

  /// Active goals not scheduled today.
  final List<Goal> notToday;

  int get doneCount => items.where((item) => item.isDone).length;

  bool get hasNoGoals => items.isEmpty && notToday.isEmpty;
  bool get nothingToday => items.isEmpty && notToday.isNotEmpty;
  bool get allDone => items.isNotEmpty && doneCount == items.length;

  static TodayState build(
    LocalDate date,
    List<Goal> goals,
    List<DailyLog> logs,
  ) {
    final byGoal = {for (final log in logs) log.goalId: log};
    return TodayState(
      date: date,
      items: [
        for (final goal in goals)
          if (goal.isScheduledOn(date)) TodayItem(goal, byGoal[goal.id]),
      ],
      notToday: [
        for (final goal in goals)
          if (!goal.isScheduledOn(date)) goal,
      ],
    );
  }
}
