import '../../../core/time/local_date.dart';
import 'budget_thinning.dart';
import 'day_goal.dart';
import 'day_walk.dart';
import 'line_picker.dart';
import 'planned_reminder.dart';
import 'reminder_snapshot.dart';
import 'tone_rules.dart';
import 'zone_rules.dart';

/// The final reminder comes this long before quiet hours (or midnight).
const int finalLeadMinutes = 15;

/// Regular reminders this close before the final one are dropped.
const int finalQuietMinutes = 10;

/// Today's reminders after [now]: the full-cadence walk, minus what a
/// session or snooze silences, plus the final reminder.
List<PlannedReminder> planToday({
  required ReminderSnapshot snapshot,
  required List<DayGoal> goals,
  required DateTime now,
  required ZoneRules zone,
  required int budget,
}) {
  if (goals.isEmpty) return const [];
  final today = zone.dateOf(now);
  final settings = snapshot.settings;
  final fast = settings.fastIntervals;
  final windows = settings.quietHours.awakeWindows();
  DateTime at(int minute) => zone.instantOf(today, minute);

  final finalMinute = settings.quietHours.dayEnd - finalLeadMinutes;
  final hasFinal =
      isAwake(finalMinute, windows) && dueAt(goals, finalMinute).isNotEmpty;
  final walk = [
    for (final m in walkDay(goals, windows))
      if (!hasFinal || m <= finalMinute - finalQuietMinutes) m,
  ];

  final silence = _silence(snapshot, now, fast: fast);
  bool audible(int minute) {
    final instant = at(minute);
    if (!instant.isAfter(now)) return false;
    return silence == null || !instant.isBefore(silence.until);
  }

  final resume = silence != null && silence.resume
      ? _resumeMinute(silence.until, today, zone)
      : null;
  final keepResume =
      resume != null &&
      isAwake(resume, windows) &&
      (!hasFinal || resume <= finalMinute - finalQuietMinutes) &&
      dueAt(goals, resume).isNotEmpty;
  final half = keepResume ? cadenceAt(goals, resume) ~/ 2 : 0;
  final future = thinEvenly(
    [
      for (final m in walk)
        if (audible(m) && !(keepResume && m >= resume && m < resume + half)) m,
      if (keepResume) resume,
    ]..sort(),
    budget,
  );

  final picker = LinePicker(today, linePoolSizes);
  final result = <PlannedReminder>[];
  void emit(int minute, ReminderTone tone, {required bool keep}) {
    final due = dueAt(goals, minute);
    final line = picker.next(tone);
    if (!keep) return;
    final instant = at(minute);
    result.add(
      PlannedReminder(
        id: ReminderIds.forInstant(instant),
        at: instant,
        tone: tone,
        line: line,
        leadGoalId: due.first.id,
        otherGoalIds: [for (final g in due.skip(1)) g.id],
        minutesLeft: due.first.minutesLeft,
        dayNumber: 1,
      ),
    );
  }

  ReminderTone tone(int m) =>
      toneToday(dueAt(goals, m).first, m, windows, fast: fast);
  // Past minutes still draw lines, so a re-plan later in the day picks the
  // same lines for the reminders that remain.
  final ordered = {...walk.where((m) => !at(m).isAfter(now)), ...future};
  for (final m in ordered.toList()..sort()) {
    emit(m, tone(m), keep: future.contains(m));
  }
  if (hasFinal && audible(finalMinute)) {
    emit(finalMinute, ReminderTone.finalCall, keep: true);
  }
  return result;
}

typedef _Silence = ({DateTime until, bool resume});

/// Pause wait before reminders resume about a paused session.
Duration pauseGrace({required bool fast}) => Duration(minutes: fast ? 1 : 15);

/// The latest of: a running session's end, a pause plus [pauseGrace], a
/// snooze. [resume] is true when a reminder should fire right when it ends.
_Silence? _silence(ReminderSnapshot s, DateTime now, {required bool fast}) {
  _Silence? result;
  void consider(DateTime? until, {required bool resume}) {
    if (until == null || !until.isAfter(now)) return;
    if (result == null || until.isAfter(result!.until)) {
      result = (until: until.toUtc(), resume: resume);
    }
  }

  final session = s.session;
  if (session != null && session.running) {
    consider(session.completesAt, resume: false);
  }
  if (session != null && !session.running && session.pausedAt != null) {
    consider(session.pausedAt!.add(pauseGrace(fast: fast)), resume: true);
  }
  consider(s.settings.snoozedUntil, resume: true);
  return result;
}

int? _resumeMinute(DateTime until, LocalDate today, ZoneRules zone) {
  final instant = ceilToMinute(until);
  if (zone.dateOf(instant) != today) return null;
  return zone.minutesOf(instant);
}
