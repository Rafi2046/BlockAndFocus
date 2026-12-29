// Drift column checks refer to the column's own getter by design.
// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

import '../converters.dart';

/// A daily goal. Enum-like columns are stored as their Dart names and mapped
/// in the goals feature, so this layer stays free of feature types.
@DataClassName('GoalRow')
class Goals extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Validated to 60 visible characters in Dart. The database allows 240
  /// code points because Bangla characters often span several.
  TextColumn get title => text().check(title.length.isBetweenValues(1, 240))();

  TextColumn get iconKey => text()();
  TextColumn get colorKey => text()();

  IntColumn get targetMinutes =>
      integer().check(targetMinutes.isBetweenValues(1, 600))();

  /// Bit 0 is Monday … bit 6 is Sunday. At least one day is required.
  IntColumn get repeatDays =>
      integer().check(repeatDays.isBetweenValues(1, 127))();

  TextColumn get startDate => text().map(const LocalDateConverter())();

  /// The last day whose logs have been backfilled. Null until the first run.
  TextColumn get historyThrough =>
      text().map(const LocalDateConverter()).nullable()();

  /// Reminders for this goal. On by default (schema v3).
  BoolColumn get remindersEnabled =>
      boolean().withDefault(const Constant(true))();

  /// Minutes after local midnight: when reminders for this goal start.
  IntColumn get reminderStartMinutes => integer()
      .withDefault(const Constant(540))
      .check(reminderStartMinutes.isBetweenValues(0, 1439))();

  /// `gentle`, `normal` or `persistent` (shown as Crazy). Never rename.
  TextColumn get reminderIntensity =>
      text().withDefault(const Constant('normal'))();

  DateTimeColumn get archivedAt => dateTime().nullable()();
  DateTimeColumn get deletedAt => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}
