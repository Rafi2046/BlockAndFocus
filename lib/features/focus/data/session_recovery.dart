import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/time/local_date.dart';
import '../domain/focus_session.dart';
import 'session_finalizer.dart';
import 'session_mapper.dart';

/// What recovery did to the active session.
enum RecoveryOutcome {
  none,

  /// A saved instant was in the future (the clock went back); it was moved
  /// to now, keeping banked time. Alerts need rescheduling.
  rebased,

  /// The planned time had passed while the app was away.
  completed,

  /// A past day's session stayed paused too long and was ended.
  endedStale,
}

/// Brings the active session up to date after the app was away: killed,
/// backgrounded, rebooted, or the clock changed. Runs inside the caller's
/// transaction, before history backfill.
class SessionRecovery {
  const SessionRecovery(this._db, this._finalizer);

  final AppDatabase _db;
  final SessionFinalizer _finalizer;

  /// How long a previous day's session may stay paused.
  static const Duration staleAfter = Duration(minutes: 30);

  Future<RecoveryOutcome> recover(DateTime now, LocalDate today) async {
    final row =
        await (_db.select(_db.focusSessions)
              ..where((s) => s.state.isIn(const ['running', 'paused'])))
            .getSingleOrNull();
    if (row == null) return RecoveryOutcome.none;
    final session = row.toDomain();

    if (session.hasFutureTimestampAt(now)) {
      // Clamping alone would freeze the timer until the clock caught up,
      // possibly for days. Keep banked time and restart the stretch now.
      await (_db.update(
        _db.focusSessions,
      )..where((s) => s.id.equals(session.id))).write(
        session.isRunning
            ? FocusSessionsCompanion(lastResumedAt: Value(now.toUtc()))
            : FocusSessionsCompanion(pausedAt: Value(now.toUtc())),
      );
      return RecoveryOutcome.rebased;
    }

    if (session.isDueAt(now)) {
      await _finalizer.finish(
        session,
        to: SessionState.completed,
        endedAt: session.completesAt!,
        seconds: session.plannedSeconds,
        today: today,
      );
      return RecoveryOutcome.completed;
    }

    final staleAt = staleInstant(session);
    if (staleAt != null && !now.isBefore(staleAt)) {
      await _finalizer.finish(
        session,
        to: SessionState.ended,
        endedAt: staleAt,
        seconds: session.accumulatedSeconds,
        today: today,
      );
      return RecoveryOutcome.endedStale;
    }
    return RecoveryOutcome.none;
  }

  /// When a paused session is ended automatically: 30 minutes after the
  /// later of its pause and the end of its day. Null unless paused.
  static DateTime? staleInstant(FocusSession session) {
    final paused = session.pausedAt;
    if (!session.isPaused || paused == null) return null;
    final dayEnd = session.date.addDays(1).toDateTime().toUtc();
    final from = paused.isAfter(dayEnd) ? paused : dayEnd;
    return from.add(staleAfter);
  }
}
