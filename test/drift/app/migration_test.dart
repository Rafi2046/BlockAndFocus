import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/database/app_database.dart';

import 'generated/schema.dart';
import 'generated/schema_v1.dart' as v1;
import 'generated/schema_v2.dart' as v2;

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verifier;

  setUpAll(() => verifier = SchemaVerifier(GeneratedHelper()));

  test('a fresh install matches the exported current schema', () async {
    final connection = await verifier.startAt(AppDatabase.currentSchemaVersion);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, AppDatabase.currentSchemaVersion);
    await db.close();
  });

  test('v1 to v2 validates against the exported v2 schema', () async {
    final connection = await verifier.startAt(1);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, 2);
    await db.close();
  });

  test('v1 to v2 keeps every goal and log, minutes become seconds', () async {
    const created = '2026-12-01T00:00:00.000Z';
    await verifier.testWithDataIntegrity(
      oldVersion: 1,
      newVersion: 2,
      createOld: v1.DatabaseAtV1.new,
      createNew: v2.DatabaseAtV2.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, old) {
        batch.insertAll(old.goals, [
          v1.GoalsCompanion.insert(
            title: 'Read',
            iconKey: 'book',
            colorKey: 'honey',
            targetMinutes: 20,
            repeatDays: 127,
            startDate: '2026-12-01',
            historyThrough: const Value('2026-12-27'),
            archivedAt: const Value('2026-12-27T10:00:00.000Z'),
            createdAt: created,
            updatedAt: created,
          ),
        ]);
        batch.insertAll(old.dailyLogs, [
          v1.DailyLogsCompanion.insert(
            goalId: 1,
            date: '2026-12-26',
            targetMinutes: 20,
            completedMinutes: const Value(20),
            status: 'completed',
            completionMethod: const Value('timer'),
            completedAt: const Value('2026-12-26T09:00:00.000Z'),
          ),
          v1.DailyLogsCompanion.insert(
            goalId: 1,
            date: '2026-12-27',
            targetMinutes: 20,
            completedMinutes: const Value(7),
            status: 'missed',
          ),
          v1.DailyLogsCompanion.insert(
            goalId: 1,
            date: '2026-12-28',
            targetMinutes: 20,
            status: 'pending',
          ),
        ]);
      },
      validateItems: (db) async {
        final goal = await db.select(db.goals).getSingle();
        expect(goal.title, 'Read');
        expect(goal.historyThrough, '2026-12-27');
        expect(goal.archivedAt, '2026-12-27T10:00:00.000Z');

        final logs = await (db.select(
          db.dailyLogs,
        )..orderBy([(l) => OrderingTerm(expression: l.date)])).get();
        expect(logs.map((l) => l.completedSeconds), [1200, 420, 0]);
        expect(logs.map((l) => l.status), ['completed', 'missed', 'pending']);
        expect(logs.first.completionMethod, 'timer');
        expect(logs.first.completedAt, '2026-12-26T09:00:00.000Z');
        expect(await db.select(db.focusSessions).get(), isEmpty);
      },
    );
  });

  test('after migrating, the constraints still reject bad rows', () async {
    final connection = await verifier.startAt(1);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, 2);
    await db.customStatement(
      "INSERT INTO goals (title, icon_key, color_key, target_minutes, "
      "repeat_days, start_date, created_at, updated_at) VALUES "
      "('Read', 'book', 'honey', 20, 127, '2026-12-01', 'x', 'x')",
    );
    Future<void> log(String values) => db.customStatement(
      'INSERT INTO daily_logs (goal_id, date, target_minutes, '
      'completed_seconds, status) VALUES ($values)',
    );
    await log("1, '2026-12-28', 20, 0, 'pending'");
    await expectLater(
      log("1, '2026-12-29', 20, -1, 'pending'"),
      throwsA(anything),
    );
    await expectLater(
      log("1, '2026-12-28', 20, 0, 'pending'"),
      throwsA(anything),
    );
    await expectLater(
      log("9, '2026-12-30', 20, 0, 'pending'"),
      throwsA(anything),
    );
    await db.close();
  });

  test('the latest exported schema is the current version', () {
    // When bumping the version, add a step-by-step test from each old one.
    expect(GeneratedHelper.versions.last, AppDatabase.currentSchemaVersion);
  });
}
