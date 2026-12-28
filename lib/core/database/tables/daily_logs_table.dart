// Drift column checks refer to the column's own getter by design.
// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

import '../converters.dart';
import 'goals_table.dart';

/// One goal on one calendar day. History: past rows are never rewritten by
/// goal edits.
@DataClassName('DailyLogRow')
@TableIndex(name: 'daily_logs_date', columns: {#date})
class DailyLogs extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get goalId => integer().references(Goals, #id)();

  TextColumn get date => text().map(const LocalDateConverter())();

  /// The goal's target on this day, frozen when the row is created.
  IntColumn get targetMinutes =>
      integer().check(targetMinutes.isBetweenValues(1, 600))();

  /// Real tracked seconds only. Manual completion never changes it.
  IntColumn get completedSeconds => integer()
      .withDefault(const Constant(0))
      .check(completedSeconds.isBiggerOrEqualValue(0))();

  TextColumn get status =>
      text().check(status.isIn(const ['pending', 'completed', 'missed']))();

  TextColumn get completionMethod => text().nullable().check(
    completionMethod.isIn(const ['timer', 'manual']),
  )();

  DateTimeColumn get completedAt => dateTime().nullable()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {goalId, date},
  ];
}
