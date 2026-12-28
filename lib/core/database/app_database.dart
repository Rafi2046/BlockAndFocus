import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../time/local_date.dart';
import 'app_database.steps.dart';
import 'converters.dart';
import 'tables/daily_logs_table.dart';
import 'tables/focus_sessions_table.dart';
import 'tables/goals_table.dart';

export 'tables/daily_logs_table.dart';
export 'tables/focus_sessions_table.dart';
export 'tables/goals_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Goals, DailyLogs, FocusSessions])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// The on-device database. Opens lazily on the first query.
  factory AppDatabase.device() => AppDatabase(driftDatabase(name: 'goal_app'));

  /// Bump with a migration and `dart run drift_dev make-migrations`.
  static const int currentSchemaVersion = 2;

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
  );
}

/// Overridden in tests with an in-memory database.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.device();
  ref.onDispose(db.close);
  return db;
});
