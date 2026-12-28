import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../time/local_date.dart';
import 'converters.dart';
import 'tables/daily_logs_table.dart';
import 'tables/goals_table.dart';

export 'tables/daily_logs_table.dart';
export 'tables/goals_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Goals, DailyLogs])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// The on-device database. Opens lazily on the first query.
  factory AppDatabase.device() => AppDatabase(driftDatabase(name: 'goal_app'));

  /// Bump with a migration and `dart run drift_dev make-migrations`.
  static const int currentSchemaVersion = 1;

  @override
  int get schemaVersion => currentSchemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    beforeOpen: (details) async {
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}

/// Overridden in tests with an in-memory database.
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.device();
  ref.onDispose(db.close);
  return db;
});
