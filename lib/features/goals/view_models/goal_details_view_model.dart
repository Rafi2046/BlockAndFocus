import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/result.dart';
import '../../../core/time/current_date_provider.dart';
import '../../../core/utils/combine_latest.dart';
import '../data/daily_log_repository.dart';
import '../data/goal_repository.dart';
import '../domain/day_history.dart';
import '../domain/goal.dart';

@immutable
final class GoalDetailsState {
  const GoalDetailsState(this.goal, this.lastSevenDays);

  /// Null once the goal is deleted.
  final Goal? goal;
  final List<DayEntry> lastSevenDays;
}

/// One goal with its last 7 days; archive, restore and delete.
class GoalDetailsViewModel extends StreamNotifier<GoalDetailsState> {
  GoalDetailsViewModel(this.goalId);

  final int goalId;

  GoalRepository get _goals => ref.read(goalRepositoryProvider);

  @override
  Stream<GoalDetailsState> build() {
    final today = ref.watch(currentDateProvider);
    final goals = ref.watch(goalRepositoryProvider);
    final logs = ref.watch(dailyLogRepositoryProvider);
    return combineLatest2(
      goals.watchGoal(goalId),
      logs.watchRange(goalId, today.addDays(-6), today),
      (goal, logList) => GoalDetailsState(
        goal,
        goal == null ? const [] : dayHistory(goal, logList, today),
      ),
    );
  }

  Future<Result<void>> archive() => _goals.archive(goalId);

  Future<Result<void>> restore() => _goals.restore(goalId);

  Future<Result<void>> delete() => _goals.delete(goalId);
}

final goalDetailsViewModelProvider = StreamNotifierProvider.autoDispose
    .family<GoalDetailsViewModel, GoalDetailsState, int>(
      GoalDetailsViewModel.new,
    );
