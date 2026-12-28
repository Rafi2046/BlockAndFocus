import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/time/local_date.dart';
import '../../goals/domain/daily_log.dart';
import '../domain/focus_session.dart';

/// Ends a session and credits its time to the day it counts toward. Runs
/// inside the caller's transaction.
///
/// Idempotent: the state change is conditional on the session still being
/// active, and time is credited only when that change hit exactly one row.
/// A second call (double tap, recovery racing the UI) changes nothing.
class SessionFinalizer {
  const SessionFinalizer(this._db);

  final AppDatabase _db;

  static const List<String> _active = ['running', 'paused'];

  /// Ends [session] as [to] at [endedAt] with [seconds] focused in total.
  /// Returns whether this call ended it.
  Future<bool> finish(
    FocusSession session, {
    required SessionState to,
    required DateTime endedAt,
    required int seconds,
    required LocalDate today,
  }) async {
    assert(!to.isActive, 'finish() needs a final state');
    final changed =
        await (_db.update(
          _db.focusSessions,
        )..where((s) => s.id.equals(session.id) & s.state.isIn(_active))).write(
          FocusSessionsCompanion(
            state: Value(to.name),
            accumulatedSeconds: Value(seconds),
            lastResumedAt: const Value(null),
            pausedAt: const Value(null),
            endedAt: Value(endedAt.toUtc()),
          ),
        );
    if (changed != 1) return false;
    await _credit(session, seconds, endedAt.toUtc(), today);
    return true;
  }

  /// Adds the session's seconds to its day and resolves that day: completed
  /// by timer once the target is reached (at [endedAt]); otherwise missed if
  /// the day is already over; otherwise still pending.
  Future<void> _credit(
    FocusSession session,
    int seconds,
    DateTime endedAt,
    LocalDate today,
  ) async {
    final log = await _logFor(session);
    final total = log.completedSeconds + seconds;
    final String status;
    var method = Value<String?>.absent();
    var completedAt = Value<DateTime?>.absent();
    if (log.status == LogStatus.completed.name) {
      status = log.status;
    } else if (total >= log.targetMinutes * 60) {
      status = LogStatus.completed.name;
      method = Value(CompletionMethod.timer.name);
      completedAt = Value(endedAt);
    } else if (session.date.isBefore(today)) {
      status = LogStatus.missed.name;
    } else {
      status = LogStatus.pending.name;
    }
    await (_db.update(_db.dailyLogs)..where((l) => l.id.equals(log.id))).write(
      DailyLogsCompanion(
        completedSeconds: Value(total),
        status: Value(status),
        completionMethod: method,
        completedAt: completedAt,
      ),
    );
  }

  /// The log the session counts toward. Sessions start from an existing
  /// row, so this only creates one defensively.
  Future<DailyLogRow> _logFor(FocusSession session) async {
    final query = _db.select(_db.dailyLogs)
      ..where(
        (l) =>
            l.goalId.equals(session.goalId) &
            l.date.equals(session.date.toIsoString()),
      );
    final existing = await query.getSingleOrNull();
    if (existing != null) return existing;
    final goal = await (_db.select(
      _db.goals,
    )..where((g) => g.id.equals(session.goalId))).getSingle();
    await _db
        .into(_db.dailyLogs)
        .insert(
          DailyLogsCompanion.insert(
            goalId: session.goalId,
            date: session.date,
            targetMinutes: goal.targetMinutes,
            status: LogStatus.pending.name,
          ),
        );
    return query.getSingle();
  }
}
