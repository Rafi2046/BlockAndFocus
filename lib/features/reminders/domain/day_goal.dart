import 'package:flutter/foundation.dart';

import '../../goals/domain/reminder_intensity.dart';
import 'reminder_snapshot.dart';

/// A goal that can be reminded about on one day, with its cadence.
@immutable
final class DayGoal {
  const DayGoal({
    required this.goal,
    required this.interval,
    required this.minutesLeft,
    this.paused = false,
  });

  final ReminderGoal goal;

  /// Minutes between reminders while this goal leads the stream.
  final int interval;
  final int minutesLeft;

  /// Its focus session is paused: it leads, with the paused lines.
  final bool paused;

  int get id => goal.id;
  int get start => goal.reminder.startMinutes;
  ReminderIntensity get intensity => goal.reminder.intensity;

  /// Minutes between reminders. Fast (debug): Gentle 4, Normal 2, Crazy 1.
  static int intervalFor(ReminderIntensity intensity, {required bool fast}) =>
      fast
      ? switch (intensity) {
          ReminderIntensity.gentle => 4,
          ReminderIntensity.normal => 2,
          ReminderIntensity.crazy => 1,
        }
      : intensity.interval.inMinutes;

  /// Lead order: a paused session first, then the most insistent, the
  /// longest waiting, the closest to done, and finally the oldest goal.
  static int compareLead(DayGoal a, DayGoal b) {
    if (a.paused != b.paused) return a.paused ? -1 : 1;
    final byIntensity = b.intensity.index.compareTo(a.intensity.index);
    if (byIntensity != 0) return byIntensity;
    final byStart = a.start.compareTo(b.start);
    if (byStart != 0) return byStart;
    final byLeft = a.minutesLeft.compareTo(b.minutesLeft);
    if (byLeft != 0) return byLeft;
    return a.id.compareTo(b.id);
  }
}

/// Goals due at [minute], lead first.
List<DayGoal> dueAt(List<DayGoal> goals, int minute) => [
  for (final g in goals)
    if (g.start <= minute) g,
]..sort(DayGoal.compareLead);

/// The shortest interval among goals due at [minute].
int cadenceAt(List<DayGoal> goals, int minute) => dueAt(
  goals,
  minute,
).fold(1 << 30, (shortest, g) => g.interval < shortest ? g.interval : shortest);
