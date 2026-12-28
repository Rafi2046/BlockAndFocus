import 'dart:io';

import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/database/app_database.dart';
import 'package:goal_app/core/time/local_date.dart';

void main() {
  late Directory dir;

  setUp(() => dir = Directory.systemTemp.createTempSync('goal_app_db'));
  tearDown(() => dir.deleteSync(recursive: true));

  AppDatabase open() =>
      AppDatabase(NativeDatabase(File('${dir.path}/app.sqlite')));

  test('rows survive closing and reopening the database file', () async {
    final now = DateTime.utc(2026, 12, 28, 9);
    final first = open();
    final id = await first
        .into(first.goals)
        .insert(
          GoalsCompanion.insert(
            title: 'বই পড়া',
            iconKey: 'book',
            colorKey: 'honey',
            targetMinutes: 20,
            repeatDays: 127,
            startDate: LocalDate(2026, 12, 28),
            createdAt: now,
            updatedAt: now,
          ),
        );
    await first.close();

    final second = open();
    final goal = await (second.select(
      second.goals,
    )..where((g) => g.id.equals(id))).getSingle();
    expect(goal.title, 'বই পড়া');
    expect(goal.startDate, LocalDate(2026, 12, 28));
    expect(goal.reminderStartMinutes, 540);
    expect(goal.reminderIntensity, 'normal');
    expect(goal.createdAt.isUtc, isTrue);
    expect(goal.createdAt, now);
    expect(goal.historyThrough, isNull);
    await second.close();
  });

  test('the database enforces its constraints', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final now = DateTime.utc(2026);
    GoalsCompanion goal({int minutes = 20, int days = 1}) =>
        GoalsCompanion.insert(
          title: 'x',
          iconKey: 'book',
          colorKey: 'honey',
          targetMinutes: minutes,
          repeatDays: days,
          startDate: LocalDate(2026, 1, 1),
          createdAt: now,
          updatedAt: now,
        );
    await expectLater(
      db.into(db.goals).insert(goal(minutes: 0)),
      throwsA(anything),
    );
    await expectLater(
      db.into(db.goals).insert(goal(minutes: 601)),
      throwsA(anything),
    );
    await expectLater(
      db.into(db.goals).insert(goal(days: 0)),
      throwsA(anything),
    );

    final id = await db.into(db.goals).insert(goal());
    DailyLogsCompanion log() => DailyLogsCompanion.insert(
      goalId: id,
      date: LocalDate(2026, 1, 1),
      targetMinutes: 20,
      status: 'pending',
    );
    await db.into(db.dailyLogs).insert(log());
    await expectLater(db.into(db.dailyLogs).insert(log()), throwsA(anything));
    await expectLater(
      db.into(db.dailyLogs).insert(log().copyWith(goalId: const Value(999))),
      throwsA(anything),
    );
    await db.close();
  });
}
