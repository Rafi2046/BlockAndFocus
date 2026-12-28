import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/time/local_date.dart';
import '../domain/daily_log.dart';
import '../domain/goal.dart';

/// How today's row and leftover rows react to edits, archive and restore.
/// Must run inside the caller's transaction. Completed rows and recorded
/// minutes are never lost.
class TodayRowRules {
  const TodayRowRules(this._db);

  final AppDatabase _db;

  static final String _pending = LogStatus.pending.name;
  static final String _missed = LogStatus.missed.name;

  /// After an edit, today's row follows the new settings unless completed.
  /// A pending row whose recorded minutes already meet the new target
  /// becomes completed by timer.
  Future<void> applyEdit(Goal goal, LocalDate today, DateTime nowUtc) async {
    final row = await _todayRow(goal.id, today);
    final scheduled = goal.isActive && goal.isScheduledOn(today);
    if (row == null) {
      if (!scheduled) return;
      await _db
          .into(_db.dailyLogs)
          .insert(
            DailyLogsCompanion.insert(
              goalId: goal.id,
              date: today,
              targetMinutes: goal.targetMinutes,
              status: _pending,
            ),
          );
      return;
    }
    if (row.status == LogStatus.completed.name) return;
    final byId = _db.update(_db.dailyLogs)..where((l) => l.id.equals(row.id));
    if (!scheduled && row.completedSeconds == 0) {
      await (_db.delete(_db.dailyLogs)..where((l) => l.id.equals(row.id))).go();
      return;
    }
    final target = goal.targetMinutes;
    final reached =
        row.completedSeconds > 0 && row.completedSeconds >= target * 60;
    await byId.write(
      DailyLogsCompanion(
        targetMinutes: Value(target),
        status: Value(reached ? LogStatus.completed.name : _pending),
        completionMethod: reached
            ? Value(CompletionMethod.timer.name)
            : const Value.absent(),
        completedAt: reached ? Value(nowUtc) : const Value.absent(),
      ),
    );
  }

  /// On archive or delete: today's row goes only if nothing was recorded.
  Future<void> removeUntouchedToday(int goalId, LocalDate today) {
    return (_db.delete(_db.dailyLogs)..where(
          (l) =>
              l.goalId.equals(goalId) &
              l.date.equals(today.toIsoString()) &
              l.status.equals(_pending) &
              l.completedSeconds.equals(0),
        ))
        .go();
  }

  /// Before restore: pending rows left from before the archive are removed,
  /// or, if they hold recorded minutes, closed as missed (that day was
  /// active until the goal was archived).
  Future<void> settleBeforeRestore(int goalId, LocalDate today) async {
    final before = _db.dailyLogs.date.isSmallerThanValue(today.toIsoString());
    await (_db.delete(_db.dailyLogs)..where(
          (l) =>
              l.goalId.equals(goalId) &
              before &
              l.status.equals(_pending) &
              l.completedSeconds.equals(0),
        ))
        .go();
    await (_db.update(_db.dailyLogs)..where(
          (l) => l.goalId.equals(goalId) & before & l.status.equals(_pending),
        ))
        .write(DailyLogsCompanion(status: Value(_missed)));
  }

  Future<DailyLogRow?> _todayRow(int goalId, LocalDate today) {
    return (_db.select(_db.dailyLogs)..where(
          (l) => l.goalId.equals(goalId) & l.date.equals(today.toIsoString()),
        ))
        .getSingleOrNull();
  }
}
