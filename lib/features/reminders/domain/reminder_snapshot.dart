import 'package:flutter/foundation.dart';

import '../../../core/time/local_date.dart';
import '../../goals/domain/goal_reminder.dart';
import '../../goals/domain/weekday_set.dart';
import 'quiet_hours.dart';

/// What the planner needs from a goal. Only active (not archived, not
/// deleted) goals are included.
@immutable
final class ReminderGoal {
  const ReminderGoal({
    required this.id,
    required this.title,
    required this.targetMinutes,
    required this.repeatDays,
    required this.startDate,
    required this.reminder,
  });

  final int id;
  final String title;
  final int targetMinutes;
  final WeekdaySet repeatDays;
  final LocalDate startDate;
  final GoalReminder reminder;

  bool isScheduledOn(LocalDate date) =>
      !date.isBefore(startDate) && repeatDays.contains(date.weekday);

  @override
  bool operator ==(Object other) =>
      other is ReminderGoal &&
      other.id == id &&
      other.title == title &&
      other.targetMinutes == targetMinutes &&
      other.repeatDays == repeatDays &&
      other.startDate == startDate &&
      other.reminder == reminder;

  @override
  int get hashCode =>
      Object.hash(id, title, targetMinutes, repeatDays, startDate, reminder);
}

/// A goal's state on the snapshot's day, from its daily log.
typedef GoalProgress = ({bool done, int minutesLeft});

/// The active focus session, if any.
@immutable
final class SessionInfo {
  const SessionInfo({
    required this.goalId,
    required this.date,
    required this.running,
    this.completesAt,
    this.pausedAt,
  });

  final int goalId;
  final LocalDate date;
  final bool running;

  /// When a running session reaches its target (UTC).
  final DateTime? completesAt;

  /// When a paused session was paused (UTC).
  final DateTime? pausedAt;

  @override
  bool operator ==(Object other) =>
      other is SessionInfo &&
      other.goalId == goalId &&
      other.date == date &&
      other.running == running &&
      other.completesAt == completesAt &&
      other.pausedAt == pausedAt;

  @override
  int get hashCode => Object.hash(goalId, date, running, completesAt, pausedAt);
}

@immutable
final class ReminderSettings {
  const ReminderSettings({
    this.masterEnabled = true,
    this.quietHours = QuietHours.standard,
    this.snoozedUntil,
    this.fastIntervals = false,
    this.localeTag,
  });

  final bool masterEnabled;
  final QuietHours quietHours;
  final DateTime? snoozedUntil;

  /// Debug only: minutes instead of hours.
  final bool fastIntervals;

  /// Not used for planning, but part of what's rendered.
  final String? localeTag;

  @override
  bool operator ==(Object other) =>
      other is ReminderSettings &&
      other.masterEnabled == masterEnabled &&
      other.quietHours == quietHours &&
      other.snoozedUntil == snoozedUntil &&
      other.fastIntervals == fastIntervals &&
      other.localeTag == localeTag;

  @override
  int get hashCode => Object.hash(
    masterEnabled,
    quietHours,
    snoozedUntil,
    fastIntervals,
    localeTag,
  );
}

/// Everything the planner reads from storage. Compared after applying: if
/// it changed meanwhile, the plan is stale and is made again.
@immutable
final class ReminderSnapshot {
  const ReminderSnapshot({
    required this.date,
    required this.goals,
    this.progress = const {},
    this.mutedToday = const {},
    this.session,
    this.settings = const ReminderSettings(),
  });

  /// The day [progress] and [mutedToday] refer to.
  final LocalDate date;
  final List<ReminderGoal> goals;
  final Map<int, GoalProgress> progress;
  final Set<int> mutedToday;
  final SessionInfo? session;
  final ReminderSettings settings;

  @override
  bool operator ==(Object other) =>
      other is ReminderSnapshot &&
      other.date == date &&
      listEquals(other.goals, goals) &&
      mapEquals(other.progress, progress) &&
      setEquals(other.mutedToday, mutedToday) &&
      other.session == session &&
      other.settings == settings;

  @override
  int get hashCode => Object.hash(
    date,
    Object.hashAll(goals),
    Object.hashAllUnordered(progress.entries.map((e) => (e.key, e.value))),
    Object.hashAllUnordered(mutedToday),
    session,
    settings,
  );
}
