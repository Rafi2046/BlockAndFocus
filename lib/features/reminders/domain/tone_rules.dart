import 'day_goal.dart';
import 'planned_reminder.dart';
import 'quiet_hours.dart';

/// Kaku gets firmer with time, not with the number of reminders, so every
/// intensity escalates at the same human pace: under 1 h friendly, 1–3 h
/// impatient, 3–6 h dramatic, then sulking. Fast mode divides by 20.
ReminderTone toneToday(
  DayGoal lead,
  int minute,
  List<MinuteWindow> windows, {
  required bool fast,
}) {
  if (lead.paused) return ReminderTone.paused;
  final elapsed = minute - firstAwakeMinute(lead.start, windows);
  final scale = fast ? 20 : 1;
  if (elapsed < 60 ~/ scale) return ReminderTone.friendly;
  if (elapsed < 180 ~/ scale) return ReminderTone.impatient;
  if (elapsed < 360 ~/ scale) return ReminderTone.dramatic;
  return ReminderTone.sulking;
}

/// The first minute at or after [minute] outside quiet hours.
int firstAwakeMinute(int minute, List<MinuteWindow> windows) {
  for (final w in windows) {
    if (minute < w.end) return minute < w.start ? w.start : minute;
  }
  return minute;
}

/// Whether [minute] is outside quiet hours.
bool isAwake(int minute, List<MinuteWindow> windows) =>
    windows.any((w) => minute >= w.start && minute < w.end);
