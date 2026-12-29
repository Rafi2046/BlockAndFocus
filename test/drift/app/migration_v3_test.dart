import 'package:drift/drift.dart';
import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/database/app_database.dart';

import 'generated/schema.dart';
import 'generated/schema_v2.dart' as v2;
import 'generated/schema_v3.dart' as v3;

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late SchemaVerifier verifier;

  setUpAll(() => verifier = SchemaVerifier(GeneratedHelper()));

  test('v1 to v3 and v2 to v3 validate against the exported schema', () async {
    for (final from in [1, 2]) {
      final connection = await verifier.startAt(from);
      final db = AppDatabase(connection);
      await verifier.migrateAndValidate(db, 3);
      await db.close();
    }
  });

  test('v2 to v3 keeps goals, logs and sessions; reminders on', () async {
    const created = '2026-12-01T00:00:00.000Z';
    await verifier.testWithDataIntegrity(
      oldVersion: 2,
      newVersion: 3,
      createOld: v2.DatabaseAtV2.new,
      createNew: v3.DatabaseAtV3.new,
      openTestedDatabase: AppDatabase.new,
      createItems: (batch, old) {
        batch.insertAll(old.goals, [
          for (final title in ['Read', 'Walk'])
            v2.GoalsCompanion.insert(
              title: title,
              iconKey: 'book',
              colorKey: 'honey',
              targetMinutes: 20,
              repeatDays: 127,
              startDate: '2026-12-01',
              reminderStartMinutes: Value(title == 'Read' ? 480 : 1020),
              reminderIntensity: Value(
                title == 'Read' ? 'gentle' : 'persistent',
              ),
              historyThrough: const Value('2026-12-27'),
              createdAt: created,
              updatedAt: created,
            ),
        ]);
        batch.insertAll(old.dailyLogs, [
          v2.DailyLogsCompanion.insert(
            goalId: 1,
            date: '2026-12-28',
            targetMinutes: 20,
            completedSeconds: const Value(1200),
            status: 'completed',
            completionMethod: const Value('timer'),
            completedAt: const Value('2026-12-28T09:00:00.000Z'),
          ),
        ]);
        batch.insertAll(old.focusSessions, [
          v2.FocusSessionsCompanion.insert(
            goalId: 2,
            date: '2026-12-28',
            plannedSeconds: 1200,
            accumulatedSeconds: const Value(300),
            state: 'paused',
            startedAt: '2026-12-28T10:00:00.000Z',
            pausedAt: const Value('2026-12-28T10:05:00.000Z'),
          ),
        ]);
      },
      validateItems: (db) async {
        final goals = await (db.select(
          db.goals,
        )..orderBy([(g) => OrderingTerm(expression: g.id)])).get();
        expect(goals.map((g) => g.title), ['Read', 'Walk']);
        expect(goals.map((g) => g.remindersEnabled), [1, 1]);
        expect(goals.map((g) => g.reminderStartMinutes), [480, 1020]);
        expect(goals.map((g) => g.reminderIntensity), ['gentle', 'persistent']);
        final log = await db.select(db.dailyLogs).getSingle();
        expect(log.completedSeconds, 1200);
        expect(log.status, 'completed');
        final session = await db.select(db.focusSessions).getSingle();
        expect(session.state, 'paused');
        expect(session.accumulatedSeconds, 300);
        expect(await db.select(db.reminderMutes).get(), isEmpty);
        expect(await db.select(db.reminderState).get(), isEmpty);
        expect(await db.select(db.reminderLog).get(), isEmpty);
      },
    );
  });

  test('v3 constraints: one state row, mutes follow their goal', () async {
    final connection = await verifier.startAt(2);
    final db = AppDatabase(connection);
    await verifier.migrateAndValidate(db, 3);
    await db.customStatement(
      "INSERT INTO goals (title, icon_key, color_key, target_minutes, "
      "repeat_days, start_date, created_at, updated_at) VALUES "
      "('Read', 'book', 'honey', 20, 127, '2026-12-01', 'x', 'x')",
    );
    await db.customStatement('INSERT INTO reminder_state (id) VALUES (1)');
    await expectLater(
      db.customStatement('INSERT INTO reminder_state (id) VALUES (2)'),
      throwsA(anything),
    );
    await expectLater(
      db.customStatement('UPDATE reminder_state SET quiet_start = 1440'),
      throwsA(anything),
    );
    Future<void> mute(int goal) => db.customStatement(
      'INSERT INTO reminder_mutes (goal_id, date, created_at) '
      "VALUES ($goal, '2026-12-28', 'x')",
    );
    await mute(1);
    await expectLater(mute(1), throwsA(anything));
    await expectLater(mute(9), throwsA(anything));
    final state = await db.select(db.reminderState).getSingle();
    expect(state.masterEnabled, isTrue);
    expect(state.quietStart, 22 * 60 + 30);
    expect(state.quietEnd, 7 * 60);
    await db.close();
  });
}
