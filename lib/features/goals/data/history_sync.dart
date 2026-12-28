import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/time/local_date.dart';
import '../domain/daily_log.dart';
import '../domain/goal.dart';
import 'mappers.dart';

/// Keeps a goal's daily logs consistent with the calendar. Every method must
/// run inside a transaction opened by the caller.
///
/// Rules:
/// - Backfill: scheduled days from `max(startDate, historyThrough + 1)`
///   through yesterday get a `missed` row; leftover `pending` rows in that
///   range become `missed`. Uses the goal as stored, so call it before
///   applying an edit. Idempotent; never writes before `startDate`.
/// - Reconcile: if today <= `historyThrough`, the clock went backwards after
///   a backfill. Rows after today that are `missed`/`pending` with no
///   recorded time and no focus session are removed, a `missed` today
///   returns to `pending`, and `historyThrough` moves back to yesterday.
///   Completed rows and recorded time are never touched.
/// - Focus sessions: a day with an active session stays `pending` during
///   backfill; ending the session resolves it (see SessionFinalizer).
///   Recovery runs before this, in the same transaction.
/// - Today: a scheduled active goal gets a `pending` row for today.
class HistorySync {
  const HistorySync(this._db);

  final AppDatabase _db;

  static const String _pending = 'pending';
  static const String _missed = 'missed';

  Future<void> syncAllActive(LocalDate today) async {
    final rows = await (_db.select(
      _db.goals,
    )..where((g) => g.archivedAt.isNull() & g.deletedAt.isNull())).get();
    for (final row in rows) {
      await syncGoal(row.toDomain(), today);
    }
  }

  /// Reconcile, backfill and ensure today's row for one active goal.
  Future<void> syncGoal(Goal goal, LocalDate today) async {
    if (!goal.isActive) return;
    var through = goal.historyThrough;
    if (through != null && !today.isAfter(through)) {
      await _reconcile(goal.id, today);
      through = today.addDays(-1);
    }
    await _backfill(goal, today, through);
    await ensureTodayRow(goal, today);
  }

  Future<void> _reconcile(int goalId, LocalDate today) async {
    final logs = _db.dailyLogs;
    final todayIso = today.toIsoString();
    await (_db.delete(logs)..where(
          (l) =>
              l.goalId.equals(goalId) &
              l.date.isBiggerThanValue(todayIso) &
              l.status.isIn(const [_pending, _missed]) &
              l.completedSeconds.equals(0) &
              notExistsQuery(
                _db.select(_db.focusSessions)..where(
                  (s) =>
                      s.goalId.equalsExp(l.goalId) & s.date.equalsExp(l.date),
                ),
              ),
        ))
        .go();
    await (_db.update(logs)..where(
          (l) =>
              l.goalId.equals(goalId) &
              l.date.equals(todayIso) &
              l.status.equals(_missed),
        ))
        .write(const DailyLogsCompanion(status: Value(_pending)));
    await _setHistoryThrough(goalId, today.addDays(-1));
  }

  Future<void> _backfill(Goal goal, LocalDate today, LocalDate? through) async {
    final yesterday = today.addDays(-1);
    var day = through == null ? goal.startDate : through.addDays(1);
    if (day.isBefore(goal.startDate)) day = goal.startDate;
    if (!day.isAfter(yesterday)) {
      final from = day;
      await _db.batch((batch) {
        for (; !day.isAfter(yesterday); day = day.addDays(1)) {
          if (!goal.isScheduledOn(day)) continue;
          batch.insert(
            _db.dailyLogs,
            DailyLogsCompanion.insert(
              goalId: goal.id,
              date: day,
              targetMinutes: goal.targetMinutes,
              status: _missed,
            ),
            mode: InsertMode.insertOrIgnore,
          );
        }
      });
      await (_db.update(_db.dailyLogs)..where(
            (l) =>
                l.goalId.equals(goal.id) &
                l.status.equals(_pending) &
                l.date.isBetweenValues(
                  from.toIsoString(),
                  yesterday.toIsoString(),
                ) &
                // Still being worked on; resolved when the session ends.
                notExistsQuery(
                  _db.select(_db.focusSessions)..where(
                    (s) =>
                        s.goalId.equalsExp(l.goalId) &
                        s.date.equalsExp(l.date) &
                        s.state.isIn(const ['running', 'paused']),
                  ),
                ),
          ))
          .write(const DailyLogsCompanion(status: Value(_missed)));
    }
    if (through == null || yesterday.isAfter(through)) {
      await _setHistoryThrough(goal.id, yesterday);
    }
  }

  /// Creates today's pending row if the goal is scheduled and has none.
  Future<void> ensureTodayRow(Goal goal, LocalDate today) async {
    if (!goal.isActive || !goal.isScheduledOn(today)) return;
    await _db
        .into(_db.dailyLogs)
        .insert(
          DailyLogsCompanion.insert(
            goalId: goal.id,
            date: today,
            targetMinutes: goal.targetMinutes,
            status: LogStatus.pending.name,
          ),
          mode: InsertMode.insertOrIgnore,
        );
  }

  Future<void> _setHistoryThrough(int goalId, LocalDate date) {
    return (_db.update(_db.goals)..where((g) => g.id.equals(goalId))).write(
      GoalsCompanion(historyThrough: Value(date)),
    );
  }
}
