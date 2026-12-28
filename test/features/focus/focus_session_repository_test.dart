import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/error/failure.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/features/focus/domain/focus_session.dart';
import 'package:goal_app/features/goals/domain/daily_log.dart';

import '../../helpers/db_harness.dart';

void main() {
  late DbHarness h;
  setUp(() => h = DbHarness());
  tearDown(() => h.close());

  Duration min(int m) => Duration(minutes: m);

  test(
    'planned time is what remains of today, so progress continues',
    () async {
      final id = await h.createGoal(minutes: 20);
      await h.recordMinutes(id, h.today, 5);
      final s = await h.start(id);
      expect(s.plannedSeconds, 15 * 60);
      expect(s.date, h.today);
      expect(s.isRunning, isTrue);
    },
  );

  test('a second session conflicts with the active one', () async {
    final read = await h.createGoal();
    final walk = await h.createGoal(title: 'Walk');
    await h.start(read);
    final result = await h.sessions.start(walk);
    expect(
      (result as Err).failure,
      isA<SessionActiveFailure>().having((f) => f.goalId, 'goalId', read),
    );
  });

  test('pause banks time, resume continues from it', () async {
    final id = await h.createGoal();
    final s = await h.start(id);
    h.clock.advance(min(5));
    expectOk(await h.sessions.pause(s.id));
    h.clock.advance(const Duration(hours: 3));
    var now = await h.session(s.id);
    expect(now.isPaused, isTrue);
    expect(now.elapsedAt(h.clock.now().toUtc()), 300);

    expectOk(await h.sessions.resume(s.id));
    h.clock.advance(min(2));
    now = await h.session(s.id);
    expect(now.elapsedAt(h.clock.now().toUtc()), 420);
  });

  test('ending early saves the time once; today stays pending', () async {
    final id = await h.createGoal();
    final s = await h.start(id);
    h.clock.advance(min(7));
    expectOk(await h.sessions.end(s.id));
    expectOk(await h.sessions.end(s.id)); // double tap
    expectOk(await h.sessions.recover());
    final log = await h.logOn(id, h.today);
    expect(log.completedSeconds, 7 * 60);
    expect(log.status, LogStatus.pending);
    expect((await h.session(s.id)).state, SessionState.ended);
    expect(await h.active(), isNull);
  });

  test(
    'reaching the target completes by timer, at the moment reached',
    () async {
      final id = await h.createGoal(minutes: 20);
      final s = await h.start(id);
      final started = h.clock.now().toUtc();
      h.clock.advance(min(45)); // app was away well past the target
      expectOk(await h.sessions.complete(s.id));
      expectOk(await h.sessions.complete(s.id));
      expectOk(await h.sessions.recover());
      final log = await h.logOn(id, h.today);
      expect(log.status, LogStatus.completed);
      expect(log.completionMethod, CompletionMethod.timer);
      expect(log.completedSeconds, 20 * 60);
      expect(log.completedAt, started.add(min(20)));
      expect((await h.session(s.id)).state, SessionState.completed);
    },
  );

  test('pausing or ending after the target completes instead', () async {
    final id = await h.createGoal(minutes: 10);
    final s = await h.start(id);
    h.clock.advance(min(12));
    expectOk(await h.sessions.pause(s.id));
    expect((await h.session(s.id)).state, SessionState.completed);
    expect((await h.logOn(id, h.today)).completedSeconds, 600);
  });

  test('completing early is ignored', () async {
    final id = await h.createGoal();
    final s = await h.start(id);
    h.clock.advance(min(3));
    expectOk(await h.sessions.complete(s.id));
    expect((await h.session(s.id)).isRunning, isTrue);
  });

  test('nothing to start once today is done or not scheduled', () async {
    final id = await h.createGoal();
    expectOk(await h.logs.markDone(id));
    final result = await h.sessions.start(id);
    expect((result as Err).failure, isA<NotFoundFailure>());
  });

  test('checkpoint banks running time and keeps it running', () async {
    final id = await h.createGoal();
    final s = await h.start(id);
    h.clock.advance(min(4));
    expectOk(await h.sessions.checkpoint(s.id));
    final saved = await h.session(s.id);
    expect(saved.accumulatedSeconds, 240);
    expect(saved.lastResumedAt, h.clock.now().toUtc());
    expect(saved.isRunning, isTrue);
  });

  test('rebase cancels a wall-clock jump seen in the foreground', () async {
    final id = await h.createGoal();
    final s = await h.start(id);
    h.clock.advance(min(3));
    // The user moves the clock forward an hour while watching.
    h.clock.advance(const Duration(hours: 1));
    expectOk(await h.sessions.rebase(s.id, const Duration(hours: 1)));
    final saved = await h.session(s.id);
    expect(saved.elapsedAt(h.clock.now().toUtc()), 180);
  });
}
