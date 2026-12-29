import '../../../core/time/local_date.dart';
import 'day_goal.dart';
import 'line_picker.dart';
import 'planned_reminder.dart';
import 'quiet_hours.dart';
import 'reminder_budget.dart';
import 'today_plan.dart';
import 'tone_rules.dart';
import 'zone_rules.dart';

/// Days 2–7 when the app isn't opened again: fewer reminders each day,
/// evenly spaced from the earliest start to the final slot. Day 2 still
/// escalates gently; days 3–7 use the "away" lines. Nothing after day 7.
List<PlannedReminder> planFadeDay({
  required LocalDate date,
  required int dayNumber,
  required List<DayGoal> goals,
  required QuietHours quietHours,
  required ZoneRules zone,
}) {
  final count = ReminderBudget.fadeDays[dayNumber - 2];
  if (goals.isEmpty || count <= 0) return const [];
  final windows = quietHours.awakeWindows();
  final earliest = goals.map((g) => g.start).reduce((a, b) => a < b ? a : b);
  final first = firstAwakeMinute(earliest, windows);
  final last = quietHours.dayEnd - finalLeadMinutes;
  if (!isAwake(first, windows)) return const [];

  final minutes = <int>[
    if (count == 1 || first >= last)
      first
    else
      for (var i = 0; i < count; i++)
        first + ((last - first) * i / (count - 1)).round(),
  ].where((m) => isAwake(m, windows)).toSet().toList();

  final picker = LinePicker(date, linePoolSizes);
  final result = <PlannedReminder>[];
  for (var i = 0; i < minutes.length; i++) {
    final m = minutes[i];
    final due = dueAt(goals, m);
    if (due.isEmpty) continue;
    final tone = _tone(dayNumber, i, minutes.length);
    final at = zone.instantOf(date, m);
    result.add(
      PlannedReminder(
        id: ReminderIds.forInstant(at),
        at: at,
        tone: tone,
        line: picker.next(tone),
        leadGoalId: due.first.id,
        otherGoalIds: [for (final g in due.skip(1)) g.id],
        minutesLeft: due.first.minutesLeft,
        dayNumber: dayNumber,
      ),
    );
  }
  return result;
}

ReminderTone _tone(int day, int index, int count) {
  if (day > 2) return ReminderTone.away;
  if (count > 1 && index == count - 1) return ReminderTone.finalCall;
  return index < count / 2 ? ReminderTone.friendly : ReminderTone.impatient;
}
