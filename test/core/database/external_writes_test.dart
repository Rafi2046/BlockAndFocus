import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/database/app_database.dart';
import 'package:goal_app/core/database/external_writes.dart';
import 'package:goal_app/core/time/local_date.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Directory dir;
  late AppDatabase app;
  late AppDatabase background;

  AppDatabase open() => AppDatabase(
    NativeDatabase(
      File('${dir.path}/goal_app.sqlite'),
      setup: AppDatabase.configureConnection,
    ),
  );

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('external_writes');
    app = open();
    await app.customSelect('SELECT 1').get();
    background = open();
  });
  tearDown(() async {
    await app.close();
    await background.close();
    await dir.delete(recursive: true);
  });

  Future<void> insertMute(AppDatabase db) async {
    final goal = await db
        .into(db.goals)
        .insert(
          GoalsCompanion.insert(
            title: 'Read',
            iconKey: 'book',
            colorKey: 'honey',
            targetMinutes: 20,
            repeatDays: 127,
            startDate: LocalDate(2026, 12, 29),
            createdAt: DateTime.utc(2026),
            updatedAt: DateTime.utc(2026),
          ),
        );
    await db
        .into(db.reminderMutes)
        .insert(
          ReminderMutesCompanion.insert(
            goalId: goal,
            date: LocalDate(2026, 12, 29),
            createdAt: DateTime.utc(2026),
          ),
        );
  }

  test('both connections use WAL and a busy timeout', () async {
    final mode = await background
        .customSelect('PRAGMA journal_mode')
        .getSingle();
    expect(mode.read<String>('journal_mode'), 'wal');
    final timeout = await app.customSelect('PRAGMA busy_timeout').getSingle();
    expect(timeout.data.values.single, 5000);
  });

  test("another connection's write reaches the app's streams only after a "
      'check', () async {
    final watcher = ExternalWriteWatcher(app);
    expect(await watcher.check(), isFalse);
    final counts = <int>[];
    final sub = app
        .select(app.reminderMutes)
        .watch()
        .listen((rows) => counts.add(rows.length));
    await pumpEventQueue();
    expect(counts, [0]);

    await insertMute(background);
    await Future<void>.delayed(const Duration(milliseconds: 50));
    expect(counts, [0], reason: 'Drift does not see the other connection');

    expect(await watcher.check(), isTrue);
    await pumpEventQueue();
    expect(counts, [0, 1]);
    expect(await watcher.check(), isFalse, reason: 'no false positives');
    await app.into(app.reminderState).insert(const ReminderStateCompanion());
    expect(await watcher.check(), isFalse, reason: 'own writes are ignored');
    await sub.cancel();
  });

  test('a ping from the background isolate refreshes at once', () async {
    final watcher = ExternalWriteWatcher(app)..start();
    addTearDown(watcher.stop);
    final counts = <int>[];
    final sub = app
        .select(app.reminderMutes)
        .watch()
        .listen((rows) => counts.add(rows.length));
    await Future<void>.delayed(const Duration(milliseconds: 100));
    await insertMute(background);
    ExternalWriteWatcher.ping();
    // Well before the 2-second poll.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(counts, [0, 1]);
    await sub.cancel();
  });
}
