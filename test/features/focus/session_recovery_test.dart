import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/focus/data/session_recovery.dart';
import 'package:goal_app/features/focus/domain/focus_session.dart';
import 'package:goal_app/features/goals/domain/daily_log.dart';

import '../../helpers/db_harness.dart';

void main() {
  final monday = LocalDate(2026, 12, 28);
  Duration min(int m) => Duration(minutes: m);

  Future<RecoveryOutcome> recover(DbHarness h) async =>
      ((await h.sessions.recover()) as Ok<RecoveryOutcome>).value;

  group('app kill and reboot', () {
    late File file;
    setUp(() {
      final dir = Directory.systemTemp.createTempSync('goal_app_focus');
      addTearDown(() => dir.deleteSync(recursive: true));
      file = File('${dir.path}/app.sqlite');
    });

    /// A new process: same file, fresh connection, clock at [at].
    DbHarness reopen(DateTime at) =>
        DbHarness(executor: NativeDatabase(file))..clock.set(at);

    test('a session that ran out while killed completes on reopen', () async {
      final first = reopen(DateTime(2026, 12, 28, 9));
      final id = await first.createGoal(minutes: 20);
      final s = await first.start(id);
      await first.close(); // killed

      final second = reopen(DateTime(2026, 12, 28, 10, 30));
      expect(await recover(second), RecoveryOutcome.completed);
      final log = await second.logOn(id, monday);
      expect(log.status, LogStatus.completed);
      expect(log.completionMethod, CompletionMethod.timer);
      expect(log.completedAt, s.startedAt.add(min(20)));
      expect(await recover(second), RecoveryOutcome.none);
      expect((await second.logOn(id, monday)).completedSeconds, 1200);
      await second.close();
    });

    test(
      'a session still within its time keeps running after reboot',
      () async {
        final first = reopen(DateTime(2026, 12, 28, 9));
        final id = await first.createGoal(minutes: 20);
        final s = await first.start(id);
        await first.close();

        final second = reopen(DateTime(2026, 12, 28, 9, 6));
        expect(await recover(second), RecoveryOutcome.none);
        final again = await second.session(s.id);
        expect(again.isRunning, isTrue);
        expect(again.elapsedAt(second.clock.now().toUtc()), 360);
        await second.close();
      },
    );

    test(
      'a month-ahead clock corrected after a kill does not freeze',
      () async {
        // The phone's clock is wrongly a month ahead when the session starts.
        final wrong = DateTime(2027, 1, 28, 9);
        final first = reopen(DateTime(2026, 12, 28, 8));
        final id = await first.createGoal(minutes: 20);
        first.clock.set(wrong);
        await first.sync();
        final s = await first.start(id);
        first.clock.advance(min(4));
        expectOk(await first.sessions.checkpoint(s.id)); // 4 min banked
        first.clock.advance(min(1));
        await first.close();

        // Clock corrected; the app reopens a month "earlier".
        final second = reopen(DateTime(2026, 12, 28, 9, 30));
        expect(await recover(second), RecoveryOutcome.rebased);
        final rebased = await second.session(s.id);
        expect(rebased.accumulatedSeconds, 240);
        expect(rebased.lastResumedAt, second.clock.now().toUtc());

        // Time moves on normally instead of waiting a month.
        second.clock.advance(min(16));
        expect(await recover(second), RecoveryOutcome.completed);
        expect((await second.session(s.id)).state, SessionState.completed);
        await second.close();
      },
    );

    test(
      'a future pause instant is rebased, so the stale rule still works',
      () async {
        final first = reopen(DateTime(2027, 1, 28, 23, 40));
        final id = await first.createGoal(minutes: 20);
        final s = await first.start(id);
        first.clock.advance(min(5));
        expectOk(await first.sessions.pause(s.id));
        await first.close();

        // Corrected back to the same session day, evening.
        final second = reopen(DateTime(2027, 1, 28, 21));
        expect(await recover(second), RecoveryOutcome.rebased);
        expect(
          (await second.session(s.id)).pausedAt,
          second.clock.now().toUtc(),
        );
        second.clock.set(DateTime(2027, 1, 29, 0, 31));
        expect(await recover(second), RecoveryOutcome.endedStale);
        await second.close();
      },
    );
  });

  group('midnight', () {
    late DbHarness h;
    setUp(() => h = DbHarness());
    tearDown(() => h.close());

    test('a running session counts toward the day it started', () async {
      h.clock.set(DateTime(2026, 12, 28, 23, 50));
      final id = await h.createGoal(minutes: 20);
      final s = await h.start(id);
      h.clock.set(DateTime(2026, 12, 29, 0, 15));
      expect(await recover(h), RecoveryOutcome.completed);
      final log = await h.logOn(id, monday);
      expect(log.status, LogStatus.completed);
      expect(log.completedAt, s.startedAt.add(min(20)));
    });

    test(
      'a past-day pause ends 30 minutes after midnight, not before',
      () async {
        h.clock.set(DateTime(2026, 12, 28, 23, 40));
        final id = await h.createGoal(minutes: 20);
        final s = await h.start(id);
        h.clock.set(DateTime(2026, 12, 28, 23, 50));
        expectOk(await h.sessions.pause(s.id)); // 10 minutes banked

        h.clock.set(DateTime(2026, 12, 29, 0, 25));
        expect(await recover(h), RecoveryOutcome.none);

        h.clock.set(DateTime(2026, 12, 29, 0, 31));
        expect(await recover(h), RecoveryOutcome.endedStale);
        final ended = await h.session(s.id);
        expect(ended.state, SessionState.ended);
        expect(ended.endedAt, DateTime(2026, 12, 29, 0, 30).toUtc());
        final log = await h.logOn(id, monday);
        expect(log.completedSeconds, 600);
        expect(log.status, LogStatus.missed);
      },
    );

    test('a long pause on the same day is left alone', () async {
      final id = await h.createGoal();
      final s = await h.start(id);
      expectOk(await h.sessions.pause(s.id));
      h.clock.advance(const Duration(hours: 6));
      expect(await recover(h), RecoveryOutcome.none);
      expect((await h.session(s.id)).isPaused, isTrue);
    });

    test(
      'a past-day session ended short resolves that day as missed',
      () async {
        h.clock.set(DateTime(2026, 12, 28, 23, 55));
        final id = await h.createGoal(minutes: 20);
        final s = await h.start(id);
        h.clock.set(DateTime(2026, 12, 29, 0, 5));
        expectOk(await h.sessions.end(s.id));
        final log = await h.logOn(id, monday);
        expect(log.completedSeconds, 600);
        expect(log.status, LogStatus.missed);
      },
    );
  });
}
