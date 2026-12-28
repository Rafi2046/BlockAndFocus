import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/result.dart';
import '../../../core/time/current_date_provider.dart';
import '../../../core/time/local_date.dart';
import '../../../core/utils/combine_latest.dart';
import '../../goals/data/goal_repository.dart';
import '../../goals/domain/goal.dart';
import '../data/focus_session_repository.dart';
import '../domain/focus_session.dart';

@immutable
final class FocusView {
  const FocusView(this.session, this.goal, this.today);

  final FocusSession session;

  /// Null if the goal was deleted after the session ended.
  final Goal? goal;
  final LocalDate today;

  /// The session counts toward an earlier day (it ran past midnight).
  bool get forEarlierDay => session.date.isBefore(today);
}

/// One session on the focus screen. Null when it doesn't exist.
class FocusViewModel extends StreamNotifier<FocusView?> {
  FocusViewModel(this.sessionId);

  final int sessionId;

  FocusSessionRepository get _sessions =>
      ref.read(focusSessionRepositoryProvider);

  @override
  Stream<FocusView?> build() {
    final today = ref.watch(currentDateProvider);
    final goals = ref.watch(goalRepositoryProvider);
    final sessions = ref
        .watch(focusSessionRepositoryProvider)
        .watchSession(sessionId);
    // A session's goal never changes, so follow it once its id is known.
    final goal = sessions
        .map((session) => session?.goalId)
        .distinct()
        .asyncExpand(
          (goalId) =>
              goalId == null ? Stream.value(null) : goals.watchGoal(goalId),
        );
    return combineLatest2(
      sessions,
      goal,
      (session, goal) =>
          session == null ? null : FocusView(session, goal, today),
    );
  }

  Future<Result<void>> pause() => _sessions.pause(sessionId);

  Future<Result<void>> resume() => _sessions.resume(sessionId);

  Future<Result<void>> end() => _sessions.end(sessionId);
}

final focusViewModelProvider = StreamNotifierProvider.autoDispose
    .family<FocusViewModel, FocusView?, int>(FocusViewModel.new);
