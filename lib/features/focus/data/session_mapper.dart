import '../../../core/database/app_database.dart';
import '../domain/focus_session.dart';

extension FocusSessionRowMapper on FocusSessionRow {
  FocusSession toDomain() => FocusSession(
    id: id,
    goalId: goalId,
    date: date,
    plannedSeconds: plannedSeconds,
    accumulatedSeconds: accumulatedSeconds,
    state: SessionState.fromKey(state),
    startedAt: startedAt.toUtc(),
    lastResumedAt: lastResumedAt?.toUtc(),
    pausedAt: pausedAt?.toUtc(),
    endedAt: endedAt?.toUtc(),
  );
}
