import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/error/failure.dart';
import '../../../core/error/result.dart';
import '../../../core/time/clock.dart';
import '../../../core/time/local_date.dart';
import '../domain/goal.dart';
import '../domain/goal_draft.dart';
import '../../focus/data/session_finalizer.dart';
import '../../focus/data/session_recovery.dart';
import 'history_sync.dart';
import 'mappers.dart';
import 'today_row_rules.dart';

/// Goals and their lifecycle. Every write that touches more than one row
/// runs in a transaction and backfills history first, using the goal as it
/// was before the change.
class GoalRepository {
  GoalRepository(this._db, this._clock)
    : _history = HistorySync(_db),
      _recovery = SessionRecovery(_db, SessionFinalizer(_db));

  final AppDatabase _db;
  final Clock _clock;
  final HistorySync _history;
  final SessionRecovery _recovery;

  LocalDate get _today => LocalDate.today(_clock);
  DateTime get _nowUtc => _clock.now().toUtc();

  /// Recover the focus session, then backfill every active goal and create
  /// today's rows. Run on app open, on resume and whenever the date changes.
  Future<Result<void>> syncHistory() => _write(() async {
    final today = _today;
    await _recovery.recover(_nowUtc, today);
    await _history.syncAllActive(today);
  });

  Stream<List<Goal>> watchActive() =>
      (_db.select(_db.goals)
            ..where((g) => g.archivedAt.isNull() & g.deletedAt.isNull())
            ..orderBy([(g) => OrderingTerm.asc(g.createdAt)]))
          .watch()
          .map((rows) => [for (final row in rows) row.toDomain()]);

  Stream<List<Goal>> watchArchived() =>
      (_db.select(_db.goals)
            ..where((g) => g.archivedAt.isNotNull() & g.deletedAt.isNull())
            ..orderBy([(g) => OrderingTerm.desc(g.archivedAt)]))
          .watch()
          .map((rows) => [for (final row in rows) row.toDomain()]);

  /// Emits null once the goal is deleted or gone.
  Stream<Goal?> watchGoal(int id) =>
      (_db.select(_db.goals)
            ..where((g) => g.id.equals(id) & g.deletedAt.isNull()))
          .watchSingleOrNull()
          .map((row) => row?.toDomain());

  /// One goal, archived included; null once deleted or gone.
  Future<Goal?> find(int id) async {
    final row = await (_db.select(
      _db.goals,
    )..where((g) => g.id.equals(id) & g.deletedAt.isNull())).getSingleOrNull();
    return row?.toDomain();
  }

  Future<Result<int>> create(GoalDraft draft) async {
    if (!draft.isValid) return const Err(ValidationFailure('draft'));
    return _write(() async {
      final now = _nowUtc;
      final id = await _db
          .into(_db.goals)
          .insert(
            GoalsCompanion.insert(
              title: draft.trimmedTitle,
              iconKey: draft.icon.name,
              colorKey: draft.color.name,
              targetMinutes: draft.targetMinutes!,
              repeatDays: draft.repeatDays.mask,
              remindersEnabled: Value(draft.reminder.enabled),
              reminderStartMinutes: Value(draft.reminder.startMinutes),
              reminderIntensity: Value(draft.reminder.intensity.key),
              startDate: _today,
              createdAt: now,
              updatedAt: now,
            ),
          );
      await _history.syncGoal(await _load(id), _today);
      return id;
    });
  }

  Future<Result<void>> update(int id, GoalDraft draft) async {
    if (!draft.isValid) return const Err(ValidationFailure('draft'));
    return _write(() async {
      final today = _today;
      await _ensureNoSession(id);
      await _history.syncGoal(await _load(id), today);
      await (_db.update(_db.goals)..where((g) => g.id.equals(id))).write(
        GoalsCompanion(
          title: Value(draft.trimmedTitle),
          iconKey: Value(draft.icon.name),
          colorKey: Value(draft.color.name),
          targetMinutes: Value(draft.targetMinutes!),
          repeatDays: Value(draft.repeatDays.mask),
          remindersEnabled: Value(draft.reminder.enabled),
          reminderStartMinutes: Value(draft.reminder.startMinutes),
          reminderIntensity: Value(draft.reminder.intensity.key),
          updatedAt: Value(_nowUtc),
        ),
      );
      final updated = await _load(id);
      await TodayRowRules(_db).applyEdit(updated, today, _nowUtc);
    });
  }

  Future<Result<void>> archive(int id) => _write(() async {
    final today = _today;
    await _ensureNoSession(id);
    await _history.syncGoal(await _load(id), today);
    await _setFlag(id, archivedAt: Value(_nowUtc));
    await TodayRowRules(_db).removeUntouchedToday(id, today);
  });

  Future<Result<void>> delete(int id) => _write(() async {
    final today = _today;
    await _ensureNoSession(id);
    await _history.syncGoal(await _load(id), today);
    await _setFlag(id, deletedAt: Value(_nowUtc));
    await TodayRowRules(_db).removeUntouchedToday(id, today);
  });

  /// Archived days never become missed: history resumes from today.
  Future<Result<void>> restore(int id) => _write(() async {
    final today = _today;
    await TodayRowRules(_db).settleBeforeRestore(id, today);
    await (_db.update(_db.goals)..where((g) => g.id.equals(id))).write(
      GoalsCompanion(
        archivedAt: const Value(null),
        historyThrough: Value(today.addDays(-1)),
        updatedAt: Value(_nowUtc),
      ),
    );
    await _history.ensureTodayRow(await _load(id), today);
  });

  Future<void> _setFlag(
    int id, {
    Value<DateTime?> archivedAt = const Value.absent(),
    Value<DateTime?> deletedAt = const Value.absent(),
  }) {
    return (_db.update(_db.goals)..where((g) => g.id.equals(id))).write(
      GoalsCompanion(
        archivedAt: archivedAt,
        deletedAt: deletedAt,
        updatedAt: Value(_nowUtc),
      ),
    );
  }

  /// Editing, archiving or deleting waits until the goal's session ends.
  Future<void> _ensureNoSession(int goalId) async {
    final active =
        await (_db.select(_db.focusSessions)..where(
              (s) =>
                  s.goalId.equals(goalId) &
                  s.state.isIn(const ['running', 'paused']),
            ))
            .getSingleOrNull();
    if (active != null) {
      throw FailureException(SessionActiveFailure(goalId));
    }
  }

  Future<Goal> _load(int id) async {
    final row = await (_db.select(
      _db.goals,
    )..where((g) => g.id.equals(id) & g.deletedAt.isNull())).getSingleOrNull();
    if (row == null) throw const FailureException(NotFoundFailure());
    return row.toDomain();
  }

  Future<Result<T>> _write<T>(Future<T> Function() action) => Result.guard(
    () => _db.transaction(action),
    onError: (error, stackTrace) => switch (error) {
      FailureException(:final failure) => failure,
      _ => StorageFailure(cause: error, stackTrace: stackTrace),
    },
  );
}

final goalRepositoryProvider = Provider<GoalRepository>(
  (ref) =>
      GoalRepository(ref.watch(appDatabaseProvider), ref.watch(clockProvider)),
);
