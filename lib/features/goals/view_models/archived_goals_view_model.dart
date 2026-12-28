import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/result.dart';
import '../data/goal_repository.dart';
import '../domain/goal.dart';

/// Archived goals, newest first, with restore.
class ArchivedGoalsViewModel extends StreamNotifier<List<Goal>> {
  @override
  Stream<List<Goal>> build() =>
      ref.watch(goalRepositoryProvider).watchArchived();

  Future<Result<void>> restore(int goalId) =>
      ref.read(goalRepositoryProvider).restore(goalId);

  void retry() => ref.invalidateSelf();
}

final archivedGoalsViewModelProvider =
    StreamNotifierProvider.autoDispose<ArchivedGoalsViewModel, List<Goal>>(
      ArchivedGoalsViewModel.new,
    );
