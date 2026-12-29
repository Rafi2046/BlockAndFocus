import 'reminder_snapshot.dart';
import 'zone_rules.dart';

/// Goals a reminder may be about at [now]. A reminder already in the tray
/// for any other goal is stale (done, muted, switched off, or its session
/// is running) and is removed.
Set<int> remindableGoalIds(
  ReminderSnapshot snapshot,
  DateTime now,
  ZoneRules zone,
) {
  if (!snapshot.settings.masterEnabled) return const {};
  final today = zone.dateOf(now);
  final fresh = snapshot.date == today;
  final session = snapshot.session;
  return {
    for (final goal in snapshot.goals)
      if (goal.reminder.enabled &&
          goal.isScheduledOn(today) &&
          !(fresh && (snapshot.progress[goal.id]?.done ?? false)) &&
          !(fresh && snapshot.mutedToday.contains(goal.id)) &&
          !(session != null && session.running && session.goalId == goal.id))
        goal.id,
  };
}
