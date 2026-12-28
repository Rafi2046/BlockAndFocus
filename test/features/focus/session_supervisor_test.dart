import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/database/app_database.dart';
import 'package:goal_app/core/error/error_reporter.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/core/time/monotonic_clock.dart';
import 'package:goal_app/features/focus/data/focus_session_repository.dart';
import 'package:goal_app/features/focus/domain/focus_session.dart';
import 'package:goal_app/features/focus/view_models/session_supervisor.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';

import '../../helpers/fake_clock.dart';
import '../../helpers/fake_monotonic_clock.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late ProviderContainer container;
  late FakeClock wall;
  late FakeMonotonicClock mono;

  setUp(() {
    wall = FakeClock(DateTime(2026, 12, 28, 9));
    mono = FakeMonotonicClock();
    container = ProviderContainer(
      retry: noAutomaticRetry,
      overrides: [
        clockProvider.overrideWithValue(wall),
        monotonicClockProvider.overrideWithValue(mono),
        // Tests call tick() themselves.
        sessionCheckIntervalProvider.overrideWithValue(const Duration(days: 1)),
        appDatabaseProvider.overrideWith((ref) {
          final db = AppDatabase(NativeDatabase.memory());
          ref.onDispose(db.close);
          return db;
        }),
      ],
    );
    container.listen(sessionSupervisorProvider, (_, _) {});
  });
  tearDown(() => container.dispose());

  SessionSupervisor supervisor() =>
      container.read(sessionSupervisorProvider.notifier);
  FocusSessionRepository repo() =>
      container.read(focusSessionRepositoryProvider);
  void elapse(Duration both) {
    wall.advance(both);
    mono.advance(both);
  }

  Future<FocusSession> startSession({int minutes = 20}) async {
    final goals = container.read(goalRepositoryProvider);
    final id = await goals.create(
      GoalDraft.blank.copyWith(title: 'Read', targetMinutes: () => minutes),
    );
    final result = await repo().start((id as Ok<int>).value);
    await pumpEventQueue();
    return (result as Ok<FocusSession>).value;
  }

  Future<FocusSession> saved(int id) async =>
      (await repo().watchSession(id).first)!;

  int elapsedNow(FocusSession s) => s.elapsedAt(wall.now().toUtc());

  test('follows the active session', () async {
    expect(container.read(sessionSupervisorProvider), isNull);
    final s = await startSession();
    expect(container.read(sessionSupervisorProvider)?.id, s.id);
  });

  test('time in the background counts in full, even if the stopwatch '
      'slept', () async {
    final s = await startSession(minutes: 30);
    elapse(const Duration(minutes: 1));
    await supervisor().tick();
    await supervisor().onBackground();

    // Screen locked: 20 minutes pass, the stopwatch only saw 3.
    wall.advance(const Duration(minutes: 20));
    mono.advance(const Duration(minutes: 3));
    await supervisor().onForeground();
    await pumpEventQueue();
    elapse(const Duration(seconds: 1));
    await supervisor().tick();

    expect(elapsedNow(await saved(s.id)), 21 * 60 + 1);
  });

  test(
    'a clock change in the foreground does not change elapsed time',
    () async {
      final s = await startSession();
      elapse(const Duration(minutes: 2));
      await supervisor().tick();

      // The user sets the clock an hour ahead; one real second passes.
      wall.advance(const Duration(hours: 1, seconds: 1));
      mono.advance(const Duration(seconds: 1));
      await supervisor().tick();
      await pumpEventQueue();
      expect(elapsedNow(await saved(s.id)), 121);

      // And back by a day.
      wall.advance(const Duration(days: -1, seconds: 1));
      mono.advance(const Duration(seconds: 1));
      await supervisor().tick();
      await pumpEventQueue();
      expect(elapsedNow(await saved(s.id)), 122);
    },
  );

  test('completes the session when its time is up', () async {
    final s = await startSession(minutes: 1);
    elapse(const Duration(seconds: 30));
    await supervisor().tick();
    elapse(const Duration(seconds: 31));
    await supervisor().tick();
    await pumpEventQueue();
    expect((await saved(s.id)).state, SessionState.completed);
    expect(container.read(sessionSupervisorProvider), isNull);
  });

  test('backgrounding saves a checkpoint', () async {
    final s = await startSession();
    elapse(const Duration(minutes: 5));
    await supervisor().onBackground();
    final checkpoint = await saved(s.id);
    expect(checkpoint.accumulatedSeconds, 300);
    expect(checkpoint.lastResumedAt, wall.now().toUtc());
  });
}
