// Drift column checks refer to the column's own getter by design.
// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

import '../converters.dart';
import 'goals_table.dart';

/// One focus session. Elapsed time is derived from the saved UTC instants:
/// `accumulated + (now - last_resumed_at)` while running, capped at planned.
///
/// At most one session is active (running or paused) in the whole table,
/// enforced by a partial unique index on a constant-per-active-row value.
@DataClassName('FocusSessionRow')
@TableIndex(name: 'focus_sessions_goal_date', columns: {#goalId, #date})
@TableIndex.sql(
  "CREATE UNIQUE INDEX focus_sessions_one_active ON focus_sessions "
  "((state IN ('running', 'paused'))) "
  "WHERE state IN ('running', 'paused')",
)
class FocusSessions extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get goalId => integer().references(Goals, #id)();

  /// The day this session counts toward: the local day it started.
  TextColumn get date => text().map(const LocalDateConverter())();

  /// What remained of the day's target when the session started.
  IntColumn get plannedSeconds =>
      integer().check(plannedSeconds.isBetweenValues(1, 600 * 60))();

  /// Seconds banked by earlier running stretches.
  IntColumn get accumulatedSeconds => integer()
      .withDefault(const Constant(0))
      .check(accumulatedSeconds.isBiggerOrEqualValue(0))();

  TextColumn get state => text().check(
    state.isIn(const ['running', 'paused', 'completed', 'ended']),
  )();

  DateTimeColumn get startedAt => dateTime()();

  /// Start of the current running stretch. Set only while running.
  DateTimeColumn get lastResumedAt => dateTime().nullable()();

  /// When the session was paused. Set only while paused.
  DateTimeColumn get pausedAt => dateTime().nullable()();

  /// When the target was reached or the session was ended.
  DateTimeColumn get endedAt => dateTime().nullable()();

  @override
  List<String> get customConstraints => const [
    'CHECK (accumulated_seconds <= planned_seconds)',
    "CHECK ((state = 'running') = (last_resumed_at IS NOT NULL))",
    "CHECK ((state = 'paused') = (paused_at IS NOT NULL))",
    "CHECK ((state IN ('completed', 'ended')) = (ended_at IS NOT NULL))",
  ];
}
