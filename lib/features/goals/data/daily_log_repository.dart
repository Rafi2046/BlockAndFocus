import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/error/failure.dart';
import '../../../core/error/result.dart';
import '../../../core/time/clock.dart';
import '../../../core/time/local_date.dart';
import '../domain/daily_log.dart';
import 'mappers.dart';

/// Reading logs and the manual "done" / undo actions.
class DailyLogRepository {
  const DailyLogRepository(this._db, this._clock);

  final AppDatabase _db;
  final Clock _clock;

  Stream<List<DailyLog>> watchDate(LocalDate date) =>
      (_db.select(_db.dailyLogs)
            ..where((l) => l.date.equals(date.toIsoString())))
          .watch()
          .map((rows) => [for (final row in rows) row.toDomain()]);

  /// Logs for one goal between [from] and [to], inclusive.
  Stream<List<DailyLog>> watchRange(int goalId, LocalDate from, LocalDate to) =>
      (_db.select(_db.dailyLogs)
            ..where(
              (l) =>
                  l.goalId.equals(goalId) &
                  l.date.isBetweenValues(from.toIsoString(), to.toIsoString()),
            )
            ..orderBy([(l) => OrderingTerm.asc(l.date)]))
          .watch()
          .map((rows) => [for (final row in rows) row.toDomain()]);

  /// Completes today's pending row. Recorded minutes are left as they are.
  Future<Result<void>> markDone(int goalId) => _change(
    goalId,
    allowed: (log, _) => log.status == LogStatus.pending,
    change: DailyLogsCompanion(
      status: Value(LogStatus.completed.name),
      completionMethod: Value(CompletionMethod.manual.name),
      completedAt: Value(_clock.now().toUtc()),
    ),
  );

  /// Reverts today's manual completion. Timer completions can't be undone.
  Future<Result<void>> undo(int goalId) => _change(
    goalId,
    allowed: (log, today) => log.canUndoOn(today),
    change: DailyLogsCompanion(
      status: Value(LogStatus.pending.name),
      completionMethod: const Value(null),
      completedAt: const Value(null),
    ),
  );

  Future<Result<void>> _change(
    int goalId, {
    required bool Function(DailyLog log, LocalDate today) allowed,
    required DailyLogsCompanion change,
  }) {
    return Result.guard(
      () => _db.transaction(() async {
        final today = LocalDate.today(_clock);
        final row =
            await (_db.select(_db.dailyLogs)..where(
                  (l) =>
                      l.goalId.equals(goalId) &
                      l.date.equals(today.toIsoString()),
                ))
                .getSingleOrNull();
        if (row == null || !allowed(row.toDomain(), today)) {
          throw const FailureException(NotFoundFailure());
        }
        await (_db.update(
          _db.dailyLogs,
        )..where((l) => l.id.equals(row.id))).write(change);
      }),
      onError: (error, stackTrace) => switch (error) {
        FailureException(:final failure) => failure,
        _ => StorageFailure(cause: error, stackTrace: stackTrace),
      },
    );
  }
}

final dailyLogRepositoryProvider = Provider<DailyLogRepository>(
  (ref) => DailyLogRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(clockProvider),
  ),
);
