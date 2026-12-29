// Drift column checks refer to the column's own getter by design.
// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

/// Reminder settings and state, in one row (`id = 1`). It lives in the
/// database rather than in preferences so the background isolate that
/// handles notification actions reads the same values as the app.
@DataClassName('ReminderStateRow')
class ReminderState extends Table {
  IntColumn get id =>
      integer().withDefault(const Constant(1)).check(id.equals(1))();

  BoolColumn get masterEnabled => boolean().withDefault(const Constant(true))();

  /// Quiet hours, in minutes after local midnight. May cross midnight.
  IntColumn get quietStart => integer()
      .withDefault(const Constant(22 * 60 + 30))
      .check(quietStart.isBetweenValues(0, 1439))();

  IntColumn get quietEnd => integer()
      .withDefault(const Constant(7 * 60))
      .check(quietEnd.isBetweenValues(0, 1439))();

  /// The whole stream is silent until this instant.
  DateTimeColumn get snoozedUntil => dateTime().nullable()();

  /// The app language, for text rendered in the background isolate.
  TextColumn get localeTag => text().nullable()();

  /// Debug builds only: minutes instead of hours, for phone testing.
  BoolColumn get fastIntervals =>
      boolean().withDefault(const Constant(false))();

  /// The last notification action and which isolate handled it, for the
  /// debug screen.
  TextColumn get lastAction => text().nullable()();
  DateTimeColumn get lastActionAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
