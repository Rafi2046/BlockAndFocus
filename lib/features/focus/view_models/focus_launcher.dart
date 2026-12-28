import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/failure.dart';
import '../../../core/error/result.dart';
import '../../goals/data/goal_repository.dart';
import '../data/focus_session_repository.dart';
import '../domain/focus_session.dart';

sealed class StartOutcome {
  const StartOutcome();
}

final class Started extends StartOutcome {
  const Started(this.sessionId);

  final int sessionId;
}

/// Another goal's session is active; the user chooses what to do.
final class StartConflict extends StartOutcome {
  const StartConflict(this.active, this.activeGoalTitle);

  final FocusSession active;
  final String activeGoalTitle;
}

final class StartFailed extends StartOutcome {
  const StartFailed(this.failure);

  final Failure failure;
}

/// Starting a session from a goal, including the one-active-session rule.
@immutable
class FocusLauncher {
  const FocusLauncher(this._ref);

  final Ref _ref;

  FocusSessionRepository get _sessions =>
      _ref.read(focusSessionRepositoryProvider);

  /// Starts a session for [goalId], or returns the existing one when it is
  /// already this goal's, or a conflict when it belongs to another goal.
  Future<StartOutcome> start(int goalId) async {
    final active = await _sessions.active();
    if (active != null) return _existing(active, goalId);
    switch (await _sessions.start(goalId)) {
      case Ok(:final value):
        return Started(value.id);
      case Err(failure: SessionActiveFailure()):
        final raced = await _sessions.active();
        return raced == null
            ? const StartFailed(NotFoundFailure())
            : _existing(raced, goalId);
      case Err(:final failure):
        return StartFailed(failure);
    }
  }

  /// Ends the active session (saving its time), then starts [goalId].
  Future<StartOutcome> endAndStart(int activeId, int goalId) async {
    if (await _sessions.end(activeId) case Err(:final failure)) {
      return StartFailed(failure);
    }
    return start(goalId);
  }

  Future<StartOutcome> _existing(FocusSession active, int goalId) async {
    if (active.goalId == goalId) return Started(active.id);
    final goal = await _ref.read(goalRepositoryProvider).find(active.goalId);
    return StartConflict(active, goal?.title ?? '');
  }
}

final focusLauncherProvider = Provider<FocusLauncher>(FocusLauncher.new);
