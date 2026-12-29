import 'package:drift/drift.dart';

/// Reminders as last applied to the plugin, for the debug screen ("last
/// fired" is the latest one whose time has passed). Pruned after two days.
@DataClassName('ReminderLogRow')
@TableIndex(name: 'reminder_log_fires_at', columns: {#firesAt})
class ReminderLog extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get notificationId => integer()();
  DateTimeColumn get firesAt => dateTime()();
  TextColumn get kind => text()();
  IntColumn get leadGoalId => integer().nullable()();
  TextColumn get lineId => text()();
  DateTimeColumn get appliedAt => dateTime()();
}
