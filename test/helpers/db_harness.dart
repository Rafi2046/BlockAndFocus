import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:goal_app/core/database/app_database.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/focus/data/focus_session_repository.dart';
import 'package:goal_app/features/focus/domain/focus_session.dart';
import 'package:goal_app/features/goals/data/daily_log_repository.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/data/mappers.dart';
import 'package:goal_app/features/goals/domain/daily_log.dart';
import 'package:goal_app/features/goals/domain/goal.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:goal_app/features/goals/domain/weekday_set.dart';

import 'fake_clock.dart';

/// Repositories over an in-memory database with a controllable date.
class DbHarness {
  DbHarness({QueryExecutor? executor, LocalDate? today})
    : db = AppDatabase(executor ?? NativeDatabase.memory()),
      clock = FakeClock(_noonOf(today ?? LocalDate(2026, 12, 28))) {
    goals = GoalRepository(db, clock);
    logs = DailyLogRepository(db, clock);
    sessions = FocusSessionRepository(db, clock);
  }

  final AppDatabase db;
  final FakeClock clock;
  late final GoalRepository goals;
  late final DailyLogRepository logs;
  late final FocusSessionRepository sessions;

  static DateTime _noonOf(LocalDate d) => DateTime(d.year, d.month, d.day, 12);

  LocalDate get today => LocalDate.today(clock);

  void goTo(LocalDate date) => clock.set(_noonOf(date));

  void advanceDays(int days) => goTo(today.addDays(days));

  Future<int> createGoal({
    int minutes = 20,
    WeekdaySet days = WeekdaySet.everyDay,
    String title = 'Read',
  }) async {
    final result = await goals.create(
      GoalDraft.blank.copyWith(
        title: title,
        targetMinutes: () => minutes,
        repeatDays: days,
      ),
    );
    return (result as Ok<int>).value;
  }

  Future<void> sync() async => expectOk(await goals.syncHistory());

  Future<Goal> goal(int id) async => (await (db.select(
    db.goals,
  )..where((g) => g.id.equals(id))).getSingle()).toDomain();

  /// Every log for [goalId], by date.
  Future<Map<LocalDate, DailyLog>> logsOf(int goalId) async {
    final rows =
        await (db.select(db.dailyLogs)
              ..where((l) => l.goalId.equals(goalId))
              ..orderBy([(l) => OrderingTerm.asc(l.date)]))
            .get();
    return {for (final r in rows) r.date: r.toDomain()};
  }

  /// Statuses by ISO date, compact for assertions.
  Future<Map<String, String>> statuses(int goalId) async => {
    for (final e in (await logsOf(goalId)).entries)
      e.key.toIsoString(): e.value.status.name,
  };

  /// Writes tracked time directly, in whole minutes for readability.
  Future<void> recordMinutes(int goalId, LocalDate date, int minutes) {
    return (db.update(db.dailyLogs)..where(
          (l) => l.goalId.equals(goalId) & l.date.equals(date.toIsoString()),
        ))
        .write(DailyLogsCompanion(completedSeconds: Value(minutes * 60)));
  }

  /// Starts a session and returns it, failing the test on an error.
  Future<FocusSession> start(int goalId) async =>
      ((await sessions.start(goalId)) as Ok<FocusSession>).value;

  Future<FocusSession?> active() => sessions.watchActive().first;

  Future<FocusSession> session(int id) async =>
      (await sessions.watchSession(id).first)!;

  Future<DailyLog> logOn(int goalId, LocalDate date) async =>
      (await logsOf(goalId))[date]!;

  Future<void> close() => db.close();
}

void expectOk(Result<Object?> result) {
  if (result case Err(:final failure)) {
    throw StateError('Expected Ok, got $failure');
  }
}

String iso(LocalDate d) => d.toIsoString();

LogStatus statusOf(Map<LocalDate, DailyLog> logs, LocalDate d) =>
    logs[d]!.status;
