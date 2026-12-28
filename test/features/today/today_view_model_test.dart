import 'package:drift/drift.dart' hide isNull;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/database/app_database.dart';
import 'package:goal_app/core/error/error_reporter.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/core/time/current_date_provider.dart';
import 'package:goal_app/core/time/local_date.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/daily_log.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:goal_app/features/goals/domain/weekday_set.dart';
import 'package:goal_app/features/today/view_models/today_state.dart';
import 'package:goal_app/features/today/view_models/today_view_model.dart';

import '../../helpers/db_harness.dart';
import '../../helpers/fake_clock.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ProviderContainer container;
  late FakeClock clock;
  final monday = LocalDate(2026, 12, 28);

  setUp(() {
    clock = FakeClock(DateTime(2026, 12, 28, 21));
    container = ProviderContainer(
      retry: noAutomaticRetry,
      overrides: [
        clockProvider.overrideWithValue(clock),
        appDatabaseProvider.overrideWith((ref) {
          final db = AppDatabase(NativeDatabase.memory());
          ref.onDispose(db.close);
          return db;
        }),
      ],
    );
    container.listen(todayViewModelProvider, (_, _) {});
  });
  tearDown(() => container.dispose());

  Future<TodayState> settled() async {
    await Future<void>.delayed(Duration.zero);
    return container.read(todayViewModelProvider.future);
  }

  Future<int> create({WeekdaySet days = WeekdaySet.everyDay}) async {
    final result = await container
        .read(goalRepositoryProvider)
        .create(GoalDraft.blank.copyWith(title: 'Read', repeatDays: days));
    return (result as Ok<int>).value;
  }

  test('starts with no goals', () async {
    final state = await settled();
    expect(state.hasNoGoals, isTrue);
    expect(state.date, monday);
  });

  test('lists today\'s goals and tracks completion live', () async {
    final a = await create();
    await create();
    var state = await settled();
    expect(state.items, hasLength(2));
    expect(state.doneCount, 0);

    expectOk(await container.read(todayViewModelProvider.notifier).markDone(a));
    state = await settled();
    expect(state.doneCount, 1);
    expect(state.allDone, isFalse);
  });

  test('separates goals that rest today', () async {
    await create(days: WeekdaySet.of([DateTime.friday]));
    final state = await settled();
    expect(state.nothingToday, isTrue);
    expect(
      state.notToday.single.nextScheduledAfter(monday),
      LocalDate(2027, 1, 1),
    );
  });

  test('rolls over at midnight: yesterday missed, today pending', () async {
    final id = await create();
    await settled();
    clock.set(DateTime(2026, 12, 29, 0, 0, 5));
    container.read(currentDateProvider.notifier).refresh();
    final state = await settled();
    expect(state.date, LocalDate(2026, 12, 29));
    expect(state.items.single.log!.status, LogStatus.pending);

    final db = container.read(appDatabaseProvider);
    final yesterday =
        await (db.select(db.dailyLogs)
              ..where((l) => l.goalId.equals(id) & l.date.equals('2026-12-28')))
            .getSingle();
    expect(yesterday.status, 'missed');
  });

  test('all done once every scheduled goal is complete', () async {
    final id = await create();
    await settled();
    await container.read(todayViewModelProvider.notifier).markDone(id);
    final state = await settled();
    expect(state.allDone, isTrue);
    expect(state.items.single.log!.canUndoOn(state.date), isTrue);
  });
}
