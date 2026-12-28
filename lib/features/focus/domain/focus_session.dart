import 'package:flutter/foundation.dart';

import '../../../core/time/local_date.dart';

enum SessionState {
  running,
  paused,

  /// The planned time was reached.
  completed,

  /// Ended before the target: by the user, by "Mark as done", or
  /// automatically after a long pause on a past day.
  ended;

  bool get isActive => this == running || this == paused;

  static SessionState fromKey(String key) =>
      values.firstWhere((s) => s.name == key);
}

/// A focus session. Time is derived from saved UTC instants, never from a
/// ticker: elapsed = accumulated + (now - lastResumedAt) while running,
/// clamped to [0, planned].
@immutable
final class FocusSession {
  const FocusSession({
    required this.id,
    required this.goalId,
    required this.date,
    required this.plannedSeconds,
    required this.accumulatedSeconds,
    required this.state,
    required this.startedAt,
    required this.lastResumedAt,
    required this.pausedAt,
    required this.endedAt,
  });

  final int id;
  final int goalId;

  /// The day the session counts toward: the local day it started.
  final LocalDate date;
  final int plannedSeconds;
  final int accumulatedSeconds;
  final SessionState state;

  /// All UTC.
  final DateTime startedAt;
  final DateTime? lastResumedAt;
  final DateTime? pausedAt;
  final DateTime? endedAt;

  bool get isActive => state.isActive;
  bool get isRunning => state == SessionState.running;
  bool get isPaused => state == SessionState.paused;

  /// Seconds focused by [now]. Never negative, never above planned. A saved
  /// instant in the future (clock moved back) counts as no new time.
  int elapsedAt(DateTime now) {
    final resumed = lastResumedAt;
    if (!isRunning || resumed == null) return accumulatedSeconds;
    final stretch = now.difference(resumed).inSeconds;
    final total = accumulatedSeconds + (stretch < 0 ? 0 : stretch);
    return total > plannedSeconds ? plannedSeconds : total;
  }

  int remainingAt(DateTime now) => plannedSeconds - elapsedAt(now);

  double progressAt(DateTime now) => elapsedAt(now) / plannedSeconds;

  /// When a running session reaches its planned time, by the saved instants.
  DateTime? get completesAt {
    final resumed = lastResumedAt;
    if (!isRunning || resumed == null) return null;
    return resumed.add(Duration(seconds: plannedSeconds - accumulatedSeconds));
  }

  /// Running, and the planned time has been reached by [now].
  bool isDueAt(DateTime now) => isRunning && elapsedAt(now) >= plannedSeconds;

  /// The saved resume or pause instant is after [now]: the clock went back.
  bool hasFutureTimestampAt(DateTime now) {
    final mark = isRunning ? lastResumedAt : pausedAt;
    return mark != null && mark.isAfter(now);
  }
}
