import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/app_locale_provider.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/notifications/notification_providers.dart';
import '../../../core/notifications/notification_service.dart';
import '../../goals/data/goal_repository.dart';
import '../domain/focus_session.dart';
import 'session_supervisor.dart';

/// Keeps one scheduled "time's up" alert in step with the active session:
/// scheduled at its completion instant while running, cancelled when it is
/// paused or over. Rescheduled when that instant moves (resume, recovery,
/// clock fixes), when the language changes, and on request (e.g. after
/// exact alarms are allowed).
class TimerAlerts extends Notifier<void> {
  /// What is currently scheduled, to skip redundant work.
  (int, DateTime, String)? _scheduled;

  /// Runs syncs one after another, so a cancel never overtakes a schedule.
  Future<void> _queue = Future.value();

  @override
  void build() {
    ref.listen(
      sessionSupervisorProvider,
      (_, session) => unawaited(_enqueue(session)),
      fireImmediately: true,
    );
    ref.listen(appLocaleProvider, (_, _) => unawaited(refresh()));
  }

  /// Reschedules the current alert from scratch.
  Future<void> refresh() async {
    _scheduled = null;
    await _enqueue(ref.read(sessionSupervisorProvider));
  }

  Future<void> _enqueue(FocusSession? session) =>
      _queue = _queue.then((_) => _sync(session)).catchError((Object _) {});

  Future<void> _sync(FocusSession? session) async {
    final service = ref.read(notificationServiceProvider);
    final at = session?.completesAt;
    if (session == null || at == null) {
      if (_scheduled != null || session == null) {
        _scheduled = null;
        await service.cancel(NotificationIds.focusTimer);
      }
      return;
    }
    final l10n = ref.read(appL10nProvider);
    final key = (session.id, at, l10n.localeName);
    if (key == _scheduled) return;
    _scheduled = key;
    final goal = await ref.read(goalRepositoryProvider).find(session.goalId);
    await service.scheduleAt(
      NotificationIds.focusTimer,
      at,
      focusDoneContent(l10n, goal?.title ?? '', session.id),
    );
  }
}

final timerAlertsProvider = NotifierProvider<TimerAlerts, void>(
  TimerAlerts.new,
);

/// The localized "time's up" notification for a session.
NotificationContent focusDoneContent(
  AppLocalizations l10n,
  String goalTitle,
  int sessionId,
) => NotificationContent(
  channel: NotificationChannelInfo(
    id: 'focus_timer',
    name: l10n.notifChannelName,
    description: l10n.notifChannelDescription,
  ),
  title: l10n.notifFocusDoneTitle(goalTitle),
  body: l10n.notifFocusDoneBody,
  payload: focusPayload(sessionId),
);

String focusPayload(int sessionId) => 'focus:$sessionId';

/// The session id in a focus notification's payload, if it is one.
int? sessionIdFromPayload(String? payload) {
  if (payload == null || !payload.startsWith('focus:')) return null;
  return int.tryParse(payload.substring('focus:'.length));
}
