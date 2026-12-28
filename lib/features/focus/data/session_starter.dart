import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/error/failure.dart';
import '../../../core/error/result.dart';
import '../../../core/time/local_date.dart';
import '../../goals/domain/daily_log.dart';
import '../domain/focus_session.dart';

/// Checks and creates a new session. Runs inside the caller's transaction,
/// after recovery.
class SessionStarter {
  const SessionStarter(this._db);

  final AppDatabase _db;

  /// Returns the new session's id. Fails with [SessionActiveFailure] while
  /// another session is active, or [NotFoundFailure] when the goal has
  /// nothing left to do today.
  Future<int> start(int goalId, DateTime now, LocalDate today) async {
    final active =
        await (_db.select(_db.focusSessions)
              ..where((s) => s.state.isIn(const ['running', 'paused'])))
            .getSingleOrNull();
    if (active != null) {
      throw FailureException(SessionActiveFailure(active.goalId));
    }
    final goal =
        await (_db.select(_db.goals)..where(
              (g) =>
                  g.id.equals(goalId) &
                  g.archivedAt.isNull() &
                  g.deletedAt.isNull(),
            ))
            .getSingleOrNull();
    final log =
        await (_db.select(_db.dailyLogs)..where(
              (l) =>
                  l.goalId.equals(goalId) & l.date.equals(today.toIsoString()),
            ))
            .getSingleOrNull();
    final remaining = log == null
        ? 0
        : log.targetMinutes * 60 - log.completedSeconds;
    if (goal == null ||
        log == null ||
        log.status != LogStatus.pending.name ||
        remaining <= 0) {
      throw const FailureException(NotFoundFailure());
    }
    return _db
        .into(_db.focusSessions)
        .insert(
          FocusSessionsCompanion.insert(
            goalId: goalId,
            date: today,
            plannedSeconds: remaining,
            state: SessionState.running.name,
            startedAt: now,
            lastResumedAt: Value(now),
          ),
        );
  }
}
