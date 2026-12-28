import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/error/failure.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/goals/domain/daily_log.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';

import '../../../helpers/db_harness.dart';

void main() {
  late DbHarness h;
  final monday = LocalDate(2026, 12, 28);

  setUp(() => h = DbHarness(today: monday));
  tearDown(() => h.close());

  test('mark as done keeps tracked minutes as they are', () async {
    final id = await h.createGoal();
    await h.recordMinutes(id, monday, 4);
    expectOk(await h.logs.markDone(id));
    final log = (await h.logsOf(id))[monday]!;
    expect(log.status, LogStatus.completed);
    expect(log.completionMethod, CompletionMethod.manual);
    expect(log.completedSeconds, 4 * 60);
    expect(log.completedAt, h.clock.now().toUtc());
  });

  test('undo returns to pending and preserves minutes', () async {
    final id = await h.createGoal();
    await h.recordMinutes(id, monday, 4);
    expectOk(await h.logs.markDone(id));
    expectOk(await h.logs.undo(id));
    final log = (await h.logsOf(id))[monday]!;
    expect(log.status, LogStatus.pending);
    expect(log.completionMethod, isNull);
    expect(log.completedAt, isNull);
    expect(log.completedSeconds, 4 * 60);
  });

  test('undo is refused after midnight and for timer completions', () async {
    final id = await h.createGoal(minutes: 10);
    expectOk(await h.logs.markDone(id));
    h.advanceDays(1);
    await h.sync();
    final late = await h.logs.undo(id);
    expect((late as Err).failure, isA<NotFoundFailure>());
    expect((await h.logsOf(id))[monday]!.status, LogStatus.completed);

    await h.recordMinutes(id, h.today, 10);
    final draft = GoalDraft.fromGoal(await h.goal(id));
    expectOk(await h.goals.update(id, draft));
    expect(
      (await h.logsOf(id))[h.today]!.completionMethod,
      CompletionMethod.timer,
    );
    final timer = await h.logs.undo(id);
    expect((timer as Err).failure, isA<NotFoundFailure>());
  });

  test('mark as done needs a pending row for today', () async {
    final id = await h.createGoal();
    expectOk(await h.logs.markDone(id));
    final twice = await h.logs.markDone(id);
    expect((twice as Err).failure, isA<NotFoundFailure>());
    final unknown = await h.logs.markDone(42);
    expect((unknown as Err).failure, isA<NotFoundFailure>());
  });

  test('watchDate emits after each change', () async {
    final id = await h.createGoal();
    final stream = h.logs.watchDate(monday);
    expect((await stream.first).single.status, LogStatus.pending);
    expectOk(await h.logs.markDone(id));
    expect((await stream.first).single.status, LogStatus.completed);
  });
}
