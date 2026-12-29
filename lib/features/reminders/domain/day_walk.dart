import 'day_goal.dart';
import 'quiet_hours.dart';

/// A newly due goal fires at its start only if the last reminder was at
/// least this long ago; otherwise it joins the current cadence.
const int minGapForNewGoal = 5;

/// Every regular reminder minute of one day at full cadence, ignoring
/// `now`, sessions and snoozes: one stream that fires at the shortest
/// interval among the goals due at that moment.
///
/// The result depends only on the goals and quiet hours, so re-planning
/// later in the day gives the same future minutes (stable ids).
List<int> walkDay(List<DayGoal> goals, List<MinuteWindow> windows) {
  if (goals.isEmpty) return const [];
  final starts = {for (final g in goals) g.start}.toList()..sort();
  final events = <int>[];
  for (final window in windows) {
    var t = starts.first < window.start ? window.start : starts.first;
    while (t < window.end) {
      final cadence = cadenceAt(goals, t);
      if (cadence == 1 << 30) {
        // Nothing due yet in this window: jump to the next start.
        final later = starts.where((s) => s > t);
        if (later.isEmpty) break;
        t = later.first;
        continue;
      }
      events.add(t);
      t = _next(goals, starts, t, cadence);
    }
  }
  return events;
}

int _next(List<DayGoal> goals, List<int> starts, int t, int cadence) {
  var next = t + cadence;
  for (final s in starts) {
    if (s <= t || s >= next) continue;
    if (s - t >= minGapForNewGoal) return s;
    // Starts right after a reminder: it shortens the cadence instead.
    final joined = cadenceAt(goals, s);
    if (t + joined < next) next = t + joined;
  }
  return next;
}
