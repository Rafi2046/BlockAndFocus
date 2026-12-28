import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/result.dart';
import '../../../core/time/current_date_provider.dart';
import '../../../core/utils/combine_latest.dart';
import '../../goals/data/daily_log_repository.dart';
import '../../goals/data/goal_repository.dart';
import 'today_state.dart';

/// Today's goals and logs. Rebuilds when the date changes: history is
/// synced first, then the screen follows the database live.
class TodayViewModel extends StreamNotifier<TodayState> {
  @override
  Stream<TodayState> build() async* {
    final date = ref.watch(currentDateProvider);
    final goals = ref.watch(goalRepositoryProvider);
    final logs = ref.watch(dailyLogRepositoryProvider);

    final synced = await goals.syncHistory();
    if (synced case Err(:final failure)) throw FailureException(failure);

    yield* combineLatest2(
      goals.watchActive(),
      logs.watchDate(date),
      (goalList, logList) => TodayState.build(date, goalList, logList),
    );
  }

  Future<Result<void>> markDone(int goalId) =>
      ref.read(dailyLogRepositoryProvider).markDone(goalId);

  Future<Result<void>> undo(int goalId) =>
      ref.read(dailyLogRepositoryProvider).undo(goalId);

  void retry() => ref.invalidateSelf();
}

final todayViewModelProvider =
    StreamNotifierProvider<TodayViewModel, TodayState>(TodayViewModel.new);
