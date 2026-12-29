import 'package:flutter/foundation.dart';

/// Kaku's tone, which picks the line pool and the pose.
enum ReminderTone {
  friendly,
  impatient,
  dramatic,
  sulking,
  finalCall,
  away,
  paused,
}

/// One reminder to show. The planner decides all of it; rendering only
/// turns [tone] and [line] into text.
@immutable
final class PlannedReminder {
  const PlannedReminder({
    required this.id,
    required this.at,
    required this.tone,
    required this.line,
    required this.leadGoalId,
    required this.otherGoalIds,
    required this.minutesLeft,
    required this.dayNumber,
  });

  /// Notification id, from the minute (stable across re-plans).
  final int id;

  /// UTC, on a whole minute.
  final DateTime at;
  final ReminderTone tone;

  /// Index into the tone's line pool.
  final int line;
  final int leadGoalId;
  final List<int> otherGoalIds;

  /// Minutes still needed for the lead goal.
  final int minutesLeft;

  /// 1 for today, 2–7 for the fade-out days.
  final int dayNumber;

  /// Shown until the next reminder replaces it, if any.
  bool get isFinal => tone == ReminderTone.finalCall;

  @override
  bool operator ==(Object other) =>
      other is PlannedReminder &&
      other.id == id &&
      other.at == at &&
      other.tone == tone &&
      other.line == line &&
      other.leadGoalId == leadGoalId &&
      listEquals(other.otherGoalIds, otherGoalIds) &&
      other.minutesLeft == minutesLeft &&
      other.dayNumber == dayNumber;

  @override
  int get hashCode => Object.hash(
    id,
    at,
    tone,
    line,
    leadGoalId,
    Object.hashAll(otherGoalIds),
    minutesLeft,
    dayNumber,
  );

  @override
  String toString() =>
      'Reminder($at, $tone#$line, lead $leadGoalId, +$otherGoalIds)';
}

/// Lines per tone, matching the approved lines file. The renderer checks
/// that each pool really has this many.
const Map<ReminderTone, int> linePoolSizes = {
  ReminderTone.friendly: 10,
  ReminderTone.impatient: 10,
  ReminderTone.dramatic: 10,
  ReminderTone.sulking: 10,
  ReminderTone.finalCall: 5,
  ReminderTone.away: 5,
  ReminderTone.paused: 5,
};

/// Notification ids for reminders: `first` + the minute since the epoch,
/// modulo two weeks. Unique across the 7-day horizon and stable across
/// re-plans, so a re-plan touches only reminders that changed.
abstract final class ReminderIds {
  static const int first = 10000;
  static const int span = 14 * 24 * 60;

  static int forInstant(DateTime at) =>
      first + (at.millisecondsSinceEpoch ~/ 60000) % span;

  static bool isReminder(int id) => id >= first && id < first + span;
}

/// [at] rounded up to a whole minute, in UTC.
DateTime ceilToMinute(DateTime at) {
  final micros = at.microsecondsSinceEpoch;
  const minute = 60 * 1000 * 1000;
  final rest = micros % minute;
  return DateTime.fromMicrosecondsSinceEpoch(
    rest == 0 ? micros : micros - rest + minute,
    isUtc: true,
  );
}
