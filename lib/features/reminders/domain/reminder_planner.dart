import '../../../core/time/local_date.dart';
import 'day_goal.dart';
import 'fade_plan.dart';
import 'planned_reminder.dart';
import 'reminder_budget.dart';
import 'reminder_snapshot.dart';
import 'today_plan.dart';
import 'zone_rules.dart';

/// Turns a snapshot of goals, logs, session and settings into the full list
/// of reminders to keep pending. Pure: no plugin, no database, no clock.
/// The plugin layer only applies the difference.
final class ReminderPlanner {
  const ReminderPlanner({
    this.zone = const DeviceZone(),
    this.budget = ReminderBudget.android,
  });

  final ZoneRules zone;
  final ReminderBudget budget;

  /// Days planned ahead, today included.
  static const int horizonDays = 7;

  List<PlannedReminder> plan(ReminderSnapshot snapshot, DateTime now) {
    final settings = snapshot.settings;
    if (!settings.masterEnabled) return const [];
    final today = zone.dateOf(now);
    final fresh = snapshot.date == today;
    final session = snapshot.session;
    final todayGoals = <DayGoal>[];
    for (final goal in snapshot.goals) {
      if (!goal.reminder.enabled || !goal.isScheduledOn(today)) continue;
      final progress = fresh ? snapshot.progress[goal.id] : null;
      if (progress?.done ?? false) continue;
      if (fresh && snapshot.mutedToday.contains(goal.id)) continue;
      final ownSession =
          session != null && session.goalId == goal.id && session.date == today;
      // A running session covers what's left: done when it completes.
      if (ownSession && session.running) continue;
      todayGoals.add(
        DayGoal(
          goal: goal,
          interval: DayGoal.intervalFor(
            goal.reminder.intensity,
            fast: settings.fastIntervals,
          ),
          minutesLeft: progress?.minutesLeft ?? goal.targetMinutes,
          paused: ownSession && !session.running,
        ),
      );
    }

    final result = [
      ...planToday(
        snapshot: snapshot,
        goals: todayGoals,
        now: now,
        zone: zone,
        budget: budget.today,
      ),
      for (var day = 2; day <= horizonDays; day++)
        ...planFadeDay(
          date: today.addDays(day - 1),
          dayNumber: day,
          goals: _fadeGoals(snapshot, today.addDays(day - 1)),
          quietHours: settings.quietHours,
          zone: zone,
        ),
    ];
    return result.where((r) => r.at.isAfter(now)).toList()
      ..sort((a, b) => a.at.compareTo(b.at));
  }

  List<DayGoal> _fadeGoals(ReminderSnapshot snapshot, LocalDate day) => [
    for (final goal in snapshot.goals)
      if (goal.reminder.enabled && goal.isScheduledOn(day))
        DayGoal(
          goal: goal,
          interval: goal.reminder.intensity.interval.inMinutes,
          minutesLeft: goal.targetMinutes,
        ),
  ];
}
