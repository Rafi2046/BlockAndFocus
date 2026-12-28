import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/settings/settings_repository.dart';
import '../../goals/data/goal_repository.dart';
import '../data/focus_session_repository.dart';
import 'focus_open_requests.dart';
import 'session_supervisor.dart';

/// The id of a completed session still waiting for its celebration, or
/// null. Each completed session is celebrated once: where it completed if
/// the focus view was open, otherwise on the next open of the app (the
/// focus view is opened for it through [FocusOpenRequests]). Sessions
/// whose goal was deleted are skipped.
class CelebrationController extends Notifier<int?> {
  SettingsRepository get _settings => ref.read(settingsRepositoryProvider);

  @override
  int? build() {
    ref.listen(sessionSupervisorProvider, (previous, next) {
      // The active session just finished: it may have completed.
      if (previous != null && next == null) check();
    });
    final lifecycle = AppLifecycleListener(onShow: check);
    ref.onDispose(lifecycle.dispose);
    Future.microtask(check);
    return null;
  }

  int get _celebrated =>
      int.tryParse(
        _settings.read(SettingsRepository.celebratedSessionKey) ?? '',
      ) ??
      0;

  bool isCelebrated(int sessionId) => sessionId <= _celebrated;

  /// Looks for a completed session that hasn't been celebrated.
  Future<void> check() async {
    final last = await ref.read(focusSessionRepositoryProvider).lastCompleted();
    if (!ref.mounted) return;
    if (last == null || isCelebrated(last.id)) {
      state = null;
      return;
    }
    final goal = await ref.read(goalRepositoryProvider).find(last.goalId);
    if (!ref.mounted) return;
    if (goal == null) {
      await markCelebrated(last.id); // deleted: never celebrate
      return;
    }
    state = last.id;
    ref.read(focusOpenRequestsProvider.notifier).request(last.id);
  }

  Future<void> markCelebrated(int sessionId) async {
    if (sessionId > _celebrated) {
      await _settings.write(
        SettingsRepository.celebratedSessionKey,
        '$sessionId',
      );
    }
    if (ref.mounted && state != null && state! <= sessionId) state = null;
  }
}

final celebrationControllerProvider =
    NotifierProvider<CelebrationController, int?>(CelebrationController.new);
