import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../../../core/time/local_date.dart';
import '../domain/planned_reminder.dart';
import '../domain/quiet_hours.dart';

/// Reminder state, mutes and the applied log. Every write is one
/// idempotent statement, so the action isolate can retry safely.
final class ReminderStore {
  ReminderStore(this._db);

  final AppDatabase _db;

  /// The settings row, created with defaults on first use.
  Future<ReminderStateRow> state() async {
    await _db
        .into(_db.reminderState)
        .insert(
          const ReminderStateCompanion(),
          mode: InsertMode.insertOrIgnore,
        );
    return _db.select(_db.reminderState).getSingle();
  }

  Stream<ReminderStateRow> watchState() async* {
    await state();
    yield* _db.select(_db.reminderState).watchSingle();
  }

  Future<void> _update(ReminderStateCompanion values) async {
    await state();
    await _db.update(_db.reminderState).write(values);
  }

  Future<void> snooze(DateTime until) =>
      _update(ReminderStateCompanion(snoozedUntil: Value(until.toUtc())));

  Future<void> clearSnooze() =>
      _update(const ReminderStateCompanion(snoozedUntil: Value(null)));

  Future<void> setMaster(bool enabled) =>
      _update(ReminderStateCompanion(masterEnabled: Value(enabled)));

  Future<void> setQuietHours(QuietHours quiet) => _update(
    ReminderStateCompanion(
      quietStart: Value(quiet.start),
      quietEnd: Value(quiet.end),
    ),
  );

  Future<void> setLocale(String? tag) async {
    if ((await state()).localeTag == tag) return;
    await _update(ReminderStateCompanion(localeTag: Value(tag)));
  }

  Future<void> setFastIntervals(bool fast) =>
      _update(ReminderStateCompanion(fastIntervals: Value(fast)));

  Future<void> recordAction(String action, DateTime at) => _update(
    ReminderStateCompanion(
      lastAction: Value(action),
      lastActionAt: Value(at.toUtc()),
    ),
  );

  Future<void> mute(int goalId, LocalDate date, DateTime now) => _db
      .into(_db.reminderMutes)
      .insert(
        ReminderMutesCompanion.insert(
          goalId: goalId,
          date: date,
          createdAt: now.toUtc(),
        ),
        mode: InsertMode.insertOrIgnore,
      );

  Future<void> clearMutes(LocalDate date) => (_db.delete(
    _db.reminderMutes,
  )..where((m) => m.date.equalsValue(date))).go();

  Future<Set<int>> mutesOn(LocalDate date) async {
    final rows = await (_db.select(
      _db.reminderMutes,
    )..where((m) => m.date.equalsValue(date))).get();
    return {for (final row in rows) row.goalId};
  }

  /// Replaces future log rows with [plan], keeps what already fired, and
  /// drops rows older than two days. Also stamps the state row.
  Future<void> recordPlan(List<PlannedReminder> plan, DateTime now) {
    final utc = now.toUtc();
    return _db.transaction(() async {
      await (_db.delete(_db.reminderLog)..where(
            (r) =>
                r.firesAt.isBiggerThanValue(utc) |
                r.firesAt.isSmallerThanValue(
                  utc.subtract(const Duration(days: 2)),
                ),
          ))
          .go();
      await _db.batch(
        (batch) => batch.insertAll(_db.reminderLog, [
          for (final r in plan)
            ReminderLogCompanion.insert(
              notificationId: r.id,
              firesAt: r.at,
              kind: r.tone.name,
              leadGoalId: Value(r.leadGoalId),
              lineId: '${r.tone.name}.${r.line + 1}',
              appliedAt: utc,
            ),
        ]),
      );
      await _update(ReminderStateCompanion(lastPlannedAt: Value(utc)));
    });
  }

  /// The latest applied reminder whose time has passed. Android doesn't
  /// report delivery, so this is what *should* have fired.
  Future<ReminderLogRow?> lastFired(DateTime now) =>
      (_db.select(_db.reminderLog)
            ..where((r) => r.firesAt.isSmallerOrEqualValue(now.toUtc()))
            ..orderBy([(r) => OrderingTerm.desc(r.firesAt)])
            ..limit(1))
          .getSingleOrNull();
}
