import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/error/failure.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/focus/domain/focus_session.dart';
import 'package:goal_app/features/goals/domain/daily_log.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';

import '../../helpers/db_harness.dart';

void main() {
  late DbHarness h;
  setUp(() => h = DbHarness());
  tearDown(() => h.close());

  final monday = LocalDate(2026, 12, 28);
  Duration min(int m) => Duration(minutes: m);

  group('goal changes during a session', () {
    test('editing, archiving and deleting its goal are blocked', () async {
      final id = await h.createGoal();
      await h.start(id);
      final draft = GoalDraft.fromGoal(await h.goal(id));
      for (final result in [
        await h.goals.update(id, draft.copyWith(title: 'New')),
        await h.goals.archive(id),
        await h.goals.delete(id),
      ]) {
        expect((result as Err).failure, isA<SessionActiveFailure>());
      }
      expect((await h.goal(id)).title, 'Read');
      expect((await h.goal(id)).isActive, isTrue);
    });

    test('other goals can still change', () async {
      final read = await h.createGoal();
      final walk = await h.createGoal(title: 'Walk');
      await h.start(read);
      expectOk(await h.goals.archive(walk));
    });

    test('after the session ends, editing works again', () async {
      final id = await h.createGoal();
      final s = await h.start(id);
      expectOk(await h.sessions.end(s.id));
      expectOk(await h.goals.archive(id));
    });
  });

  group('mark as done during a session', () {
    test('saves the real time, ends the session, completes manually', () async {
      final id = await h.createGoal(minutes: 20);
      final s = await h.start(id);
      h.clock.advance(min(6));
      expectOk(await h.logs.markDone(id));
      final log = await h.logOn(id, monday);
      expect(log.completedSeconds, 360);
      expect(log.status, LogStatus.completed);
      expect(log.completionMethod, CompletionMethod.manual);
      expect((await h.session(s.id)).state, SessionState.ended);
      expect(await h.active(), isNull);
    });

    test('past the target, the timer gets the credit', () async {
      final id = await h.createGoal(minutes: 10);
      final s = await h.start(id);
      h.clock.advance(min(15));
      expectOk(await h.logs.markDone(id));
      final log = await h.logOn(id, monday);
      expect(log.completionMethod, CompletionMethod.timer);
      expect(log.completedAt, s.startedAt.add(min(10)));
    });
  });

  group('history with sessions', () {
    test('backfill leaves the session day pending until it ends', () async {
      h.clock.set(DateTime(2026, 12, 28, 23, 40));
      final id = await h.createGoal(minutes: 20);
      final s = await h.start(id);
      h.clock.set(DateTime(2026, 12, 28, 23, 50));
      expectOk(await h.sessions.pause(s.id));

      h.clock.set(DateTime(2026, 12, 29, 0, 10));
      await h.sync();
      expect((await h.statuses(id))['2026-12-28'], 'pending');
      expect((await h.goal(id)).historyThrough, monday);

      // 30 minutes after midnight the paused session is ended and resolved.
      h.clock.set(DateTime(2026, 12, 29, 0, 40));
      await h.sync();
      expect(await h.active(), isNull);
      expect(await h.statuses(id), {
        '2026-12-28': 'missed',
        '2026-12-29': 'pending',
      });
      expect((await h.logOn(id, monday)).completedSeconds, 600);
    });

    test('sync completes a session that ran out overnight', () async {
      h.clock.set(DateTime(2026, 12, 28, 23, 50));
      final id = await h.createGoal(minutes: 20);
      await h.start(id);
      h.advanceDays(1);
      await h.sync();
      expect(await h.statuses(id), {
        '2026-12-28': 'completed',
        '2026-12-29': 'pending',
      });
    });

    test('a clock moved back keeps rows that have a session', () async {
      final id = await h.createGoal(minutes: 20);
      h.advanceDays(3);
      await h.sync();
      final later = h.today;
      final s = await h.start(id);
      expectOk(await h.sessions.end(s.id)); // ended at once: 0 seconds
      h.goTo(monday);
      await h.sync();
      expect((await h.statuses(id)).keys, contains(later.toIsoString()));
    });
  });
}
