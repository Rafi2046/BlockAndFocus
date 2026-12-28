import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/goals/domain/daily_log.dart';
import 'package:goal_app/features/goals/domain/goal_color.dart';

import '../../../helpers/db_harness.dart';

void main() {
  test('goals, logs and history survive reopening the database', () async {
    final dir = Directory.systemTemp.createTempSync('goal_app_repo');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/app.sqlite');
    final monday = LocalDate(2026, 12, 28);

    final first = DbHarness(executor: NativeDatabase(file), today: monday);
    final id = await first.createGoal(title: 'স্বপ্ন দেখা', minutes: 25);
    expectOk(await first.logs.markDone(id));
    first.advanceDays(2);
    await first.sync();
    expectOk(await first.goals.archive(id));
    await first.close();

    final second = DbHarness(
      executor: NativeDatabase(file),
      today: monday.addDays(2),
    );
    final goal = await second.goal(id);
    expect(goal.title, 'স্বপ্ন দেখা');
    expect(goal.targetMinutes, 25);
    expect(goal.color, GoalColor.terracotta);
    expect(goal.isArchived, isTrue);
    expect(goal.historyThrough, monday.addDays(1));
    final logs = await second.logsOf(id);
    expect(logs[monday]!.status, LogStatus.completed);
    expect(logs[monday]!.completionMethod, CompletionMethod.manual);
    expect(logs[monday.addDays(1)]!.status, LogStatus.missed);
    expect(await second.goals.watchArchived().first, hasLength(1));
    await second.close();
  });
}
