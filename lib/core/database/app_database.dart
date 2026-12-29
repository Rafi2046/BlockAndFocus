import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:sqlite3/common.dart' show CommonDatabase;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../time/local_date.dart';
import 'app_database.steps.dart';
import 'converters.dart';
import 'tables/daily_logs_table.dart';
import 'tables/focus_sessions_table.dart';
import 'tables/goals_table.dart';
import 'tables/reminder_log_table.dart';
import 'tables/reminder_mutes_table.dart';
import 'tables/reminder_state_table.dart';

export 'tables/daily_logs_table.dart';
export 'tables/focus_sessions_table.dart';
export 'tables/goals_table.dart';
export 'tables/reminder_log_table.dart';
export 'tables/reminder_mutes_table.dart';
export 'tables/reminder_state_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Goals,
    DailyLogs,
    FocusSessions,
    ReminderMutes,
    ReminderState,
    ReminderLog,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// The on-device database. Opens lazily on the first query.
  ///
  /// The app and the notification-action isolate each open their own
  /// connection to this file. WAL lets one read while the other writes, and
  /// the busy timeout makes a rare simultaneous write wait instead of
  /// failing with "database is locked".
  factory AppDatabase.device() => AppDatabase(
    driftDatabase(
      name: 'goal_app',
      native: const DriftNativeOptions(setup: configureConnection),
    ),
  );

  /// Pragmas for every on-device connection. Top-level-safe: it's sent to
  /// drift's background isolate.
  static void configureConnection(CommonDatabase db) {
    db.execute('PRAGMA journal_mode = WAL');
    db.execute('PRAGMA busy_timeout = 5000');
  }

  /// Bump with a migration and `dart run drift_dev make-migrations`.
  static const int currentSchemaVersion = 3;

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      // Tables are rebuilt during upgrades; check references afterwards.
      await customStatement('PRAGMA foreign_keys = OFF');
      await transaction(() => _steps(m, from, to));
      final broken = await customSelect('PRAGMA foreign_key_check').get();
      if (broken.isNotEmpty) {
        throw StateError('Migration broke ${broken.length} references');
      }
    },
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );

  static final OnUpgrade _steps = stepByStep(
    from1To2: (m, schema) async {
      // Minutes become seconds so short sessions aren't lost. Rebuilding
      // the table keeps every CHECK constraint and the date index.
      await m.alterTable(
        TableMigration(
          schema.dailyLogs,
          columnTransformer: {
            schema.dailyLogs.completedSeconds: const CustomExpression<int>(
              'completed_minutes * 60',
            ),
          },
          newColumns: [schema.dailyLogs.completedSeconds],
        ),
      );
      await m.createTable(schema.focusSessions);
      await m.create(schema.focusSessionsGoalDate);
      await m.create(schema.focusSessionsOneActive);
    },
    from2To3: (m, schema) async {
      // Every existing goal gets reminders on (the column default).
      await m.addColumn(schema.goals, schema.goals.remindersEnabled);
      await m.createTable(schema.reminderMutes);
      await m.createTable(schema.reminderState);
      await m.createTable(schema.reminderLog);
      await m.create(schema.reminderLogFiresAt);
    },
  );
}

/// Overridden in tests with an in-memory database.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.device();
  ref.onDispose(db.close);
  return db;
});
