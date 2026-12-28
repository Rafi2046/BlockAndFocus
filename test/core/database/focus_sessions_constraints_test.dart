import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/database/app_database.dart';
import 'package:goal_app/core/time/local_date.dart';

void main() {
  late AppDatabase db;
  final now = DateTime.utc(2026, 12, 28, 9);
  final day = LocalDate(2026, 12, 28);

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    for (final title in ['Read', 'Walk']) {
      await db
          .into(db.goals)
          .insert(
            GoalsCompanion.insert(
              title: title,
              iconKey: 'book',
              colorKey: 'honey',
              targetMinutes: 20,
              repeatDays: 127,
              startDate: day,
              createdAt: now,
              updatedAt: now,
            ),
          );
    }
  });
  tearDown(() => db.close());

  FocusSessionsCompanion session({
    int goalId = 1,
    String state = 'running',
    int accumulated = 0,
    int planned = 1200,
    DateTime? resumed,
    DateTime? paused,
    DateTime? ended,
  }) => FocusSessionsCompanion.insert(
    goalId: goalId,
    date: day,
    plannedSeconds: planned,
    accumulatedSeconds: Value(accumulated),
    state: state,
    startedAt: now,
    lastResumedAt: Value(resumed),
    pausedAt: Value(paused),
    endedAt: Value(ended),
  );

  Future<int> insert(FocusSessionsCompanion row) =>
      db.into(db.focusSessions).insert(row);

  test('only one session can be active, running or paused', () async {
    await insert(session(resumed: now));
    await expectLater(
      insert(session(goalId: 2, resumed: now)),
      throwsA(isA<SqliteException>()),
    );
    await expectLater(
      insert(session(goalId: 2, state: 'paused', paused: now)),
      throwsA(isA<SqliteException>()),
    );
    // Finished sessions don't count.
    await insert(session(goalId: 2, state: 'ended', ended: now));
    await insert(session(goalId: 2, state: 'completed', ended: now));
  });

  test('after the active one ends, another may start', () async {
    final id = await insert(session(resumed: now));
    await (db.update(db.focusSessions)..where((s) => s.id.equals(id))).write(
      FocusSessionsCompanion(
        state: const Value('ended'),
        lastResumedAt: const Value(null),
        endedAt: Value(now),
      ),
    );
    await insert(session(goalId: 2, resumed: now));
  });

  test('timestamps must match the state', () async {
    final bad = [
      session(), // running without last_resumed_at
      session(state: 'paused'), // paused without paused_at
      session(state: 'ended'), // ended without ended_at
      session(resumed: now, paused: now), // running with paused_at
      session(state: 'paused', paused: now, resumed: now),
    ];
    for (final row in bad) {
      await expectLater(insert(row), throwsA(isA<SqliteException>()));
    }
  });

  test('time stays between 0 and the planned seconds', () async {
    for (final row in [
      session(resumed: now, accumulated: -1),
      session(resumed: now, accumulated: 1201),
      session(resumed: now, planned: 0),
    ]) {
      await expectLater(insert(row), throwsA(isA<SqliteException>()));
    }
  });

  test('a session needs an existing goal', () async {
    await db.customStatement('PRAGMA foreign_keys = ON');
    await expectLater(
      insert(session(goalId: 99, resumed: now)),
      throwsA(isA<SqliteException>()),
    );
  });
}
