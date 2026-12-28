import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/focus/domain/focus_session.dart';

final DateTime t0 = DateTime.utc(2026, 12, 28, 9);

FocusSession testSession({
  int planned = 1200,
  int accumulated = 0,
  SessionState state = SessionState.running,
  DateTime? resumed,
  DateTime? paused,
}) => FocusSession(
  id: 1,
  goalId: 1,
  date: LocalDate(2026, 12, 28),
  plannedSeconds: planned,
  accumulatedSeconds: accumulated,
  state: state,
  startedAt: t0,
  lastResumedAt: state == SessionState.running ? (resumed ?? t0) : null,
  pausedAt: state == SessionState.paused ? (paused ?? t0) : null,
  endedAt: null,
);
