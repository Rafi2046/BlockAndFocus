import 'package:drift/drift.dart';
import 'package:drift/native.dart' show SqliteException;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/database/app_database.dart';
import '../../../core/error/failure.dart';
import '../../../core/error/result.dart';
import '../../../core/time/clock.dart';
import '../../../core/time/local_date.dart';
import '../domain/focus_session.dart';
import 'session_finalizer.dart';
import 'session_mapper.dart';
import 'session_recovery.dart';
import 'session_starter.dart';

/// Focus sessions. Every action reads the saved row, derives time from its
/// UTC instants, and writes back in one transaction.
class FocusSessionRepository {
  FocusSessionRepository(this._db, this._clock)
    : _finalizer = SessionFinalizer(_db) {
    _recovery = SessionRecovery(_db, _finalizer);
  }

  final AppDatabase _db;
  final Clock _clock;
  final SessionFinalizer _finalizer;
  late final SessionRecovery _recovery;

  DateTime get _now => _clock.now().toUtc();
  LocalDate get _today => LocalDate.today(_clock);

  Stream<FocusSession?> watchActive() =>
      (_db.select(_db.focusSessions)
            ..where((s) => s.state.isIn(const ['running', 'paused'])))
          .watchSingleOrNull()
          .map((row) => row?.toDomain());

  /// The active session right now (one read, no stream).
  Future<FocusSession?> active() async {
    final row =
        await (_db.select(_db.focusSessions)
              ..where((s) => s.state.isIn(const ['running', 'paused'])))
            .getSingleOrNull();
    return row?.toDomain();
  }

  Stream<FocusSession?> watchSession(int id) =>
      (_db.select(_db.focusSessions)..where((s) => s.id.equals(id)))
          .watchSingleOrNull()
          .map((row) => row?.toDomain());

  /// The most recently finished session that reached its target.
  Future<FocusSession?> lastCompleted() async {
    final row =
        await (_db.select(_db.focusSessions)
              ..where((s) => s.state.equals(SessionState.completed.name))
              ..orderBy([(s) => OrderingTerm.desc(s.endedAt)])
              ..limit(1))
            .getSingleOrNull();
    return row?.toDomain();
  }

  /// Brings the active session up to date. Also run by history sync.
  Future<Result<RecoveryOutcome>> recover() =>
      _write(() => _recovery.recover(_now, _today));

  /// Starts a session for today's pending row of [goalId]. Planned time is
  /// what remains of today's target, so partial progress continues.
  Future<Result<FocusSession>> start(int goalId) => _write(() async {
    final now = _now;
    final today = _today;
    await _recovery.recover(now, today);
    return _load(await SessionStarter(_db).start(goalId, now, today));
  });

  /// Banks the running stretch and stops the clock. A session already past
  /// its target completes instead.
  Future<Result<FocusSession>> pause(int id) => _act(id, (session, now) async {
    if (!session.isRunning) return;
    if (await _completeIfDue(session, now)) return;
    await _update(
      id,
      FocusSessionsCompanion(
        state: Value(SessionState.paused.name),
        accumulatedSeconds: Value(session.elapsedAt(now)),
        lastResumedAt: const Value(null),
        pausedAt: Value(now),
      ),
    );
  });

  Future<Result<FocusSession>> resume(int id) => _act(id, (session, now) async {
    if (!session.isPaused) return;
    await _update(
      id,
      FocusSessionsCompanion(
        state: Value(SessionState.running.name),
        lastResumedAt: Value(now),
        pausedAt: const Value(null),
      ),
    );
  });

  /// Saves running time so far as banked time (e.g. before backgrounding),
  /// which also limits what a later clock change can affect.
  Future<Result<FocusSession>> checkpoint(int id) =>
      _act(id, (session, now) async {
        if (!session.isRunning) return;
        if (await _completeIfDue(session, now)) return;
        await _update(
          id,
          FocusSessionsCompanion(
            accumulatedSeconds: Value(session.elapsedAt(now)),
            lastResumedAt: Value(now),
          ),
        );
      });

  /// The wall clock jumped by [jump] while the app watched: shift the saved
  /// instant by the same amount so elapsed time is unchanged.
  Future<Result<FocusSession>> rebase(int id, Duration jump) =>
      _act(id, (session, now) async {
        final resumed = session.lastResumedAt;
        if (!session.isRunning || resumed == null) return;
        final shifted = resumed.add(jump);
        await _update(
          id,
          FocusSessionsCompanion(
            lastResumedAt: Value(shifted.isAfter(now) ? now : shifted),
          ),
        );
      });

  /// Ends early, saving the time focused. Completes if the target was
  /// already reached.
  Future<Result<FocusSession>> end(int id) => _act(id, (session, now) async {
    if (!session.isActive) return;
    if (await _completeIfDue(session, now)) return;
    await _finalizer.finish(
      session,
      to: SessionState.ended,
      endedAt: now,
      seconds: session.elapsedAt(now),
      today: _today,
    );
  });

  /// Completes a session whose time is up. Safe to call more than once.
  Future<Result<FocusSession>> complete(int id) =>
      _act(id, (session, now) => _completeIfDue(session, now));

  Future<bool> _completeIfDue(FocusSession session, DateTime now) async {
    if (!session.isDueAt(now)) return false;
    await _finalizer.finish(
      session,
      to: SessionState.completed,
      endedAt: session.completesAt!,
      seconds: session.plannedSeconds,
      today: _today,
    );
    return true;
  }

  /// Runs [action] on session [id] and returns its saved state afterwards.
  Future<Result<FocusSession>> _act(
    int id,
    Future<void> Function(FocusSession session, DateTime now) action,
  ) => _write(() async {
    await action(await _load(id), _now);
    return _load(id);
  });

  Future<FocusSession> _load(int id) async {
    final row = await (_db.select(
      _db.focusSessions,
    )..where((s) => s.id.equals(id))).getSingleOrNull();
    if (row == null) throw const FailureException(NotFoundFailure());
    return row.toDomain();
  }

  Future<void> _update(int id, FocusSessionsCompanion change) => (_db.update(
    _db.focusSessions,
  )..where((s) => s.id.equals(id))).write(change);

  Future<Result<T>> _write<T>(Future<T> Function() action) => Result.guard(
    () => _db.transaction(action),
    onError: (error, stackTrace) => switch (error) {
      FailureException(:final failure) => failure,
      // The one-active index caught a race with another start.
      SqliteException() when error.toString().contains('one_active') =>
        const SessionActiveFailure(-1),
      _ => StorageFailure(cause: error, stackTrace: stackTrace),
    },
  );
}

final focusSessionRepositoryProvider = Provider<FocusSessionRepository>(
  (ref) => FocusSessionRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(clockProvider),
  ),
);
