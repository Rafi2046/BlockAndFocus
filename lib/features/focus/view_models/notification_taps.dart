import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/notifications/notification_providers.dart';
import '../data/focus_session_repository.dart';
import 'focus_open_requests.dart';
import 'timer_alerts.dart';

/// Opens the session a focus notification refers to, whether it launched
/// the app or was tapped while the app was alive. Recovery runs first, so
/// a session that ran out while away is shown completed.
class NotificationTaps extends Notifier<void> {
  @override
  void build() {
    final service = ref.watch(notificationServiceProvider);
    final sub = service.taps.listen((tap) => unawaited(_open(tap.payload)));
    ref.onDispose(sub.cancel);
    unawaited(
      ref.read(launchTapProvider.future).then((tap) => _open(tap?.payload)),
    );
  }

  Future<void> _open(String? payload) async {
    final sessionId = sessionIdFromPayload(payload);
    if (sessionId == null) return;
    await ref.read(focusSessionRepositoryProvider).recover();
    if (!ref.mounted) return;
    ref.read(focusOpenRequestsProvider.notifier).request(sessionId);
  }
}

final notificationTapsProvider = NotifierProvider<NotificationTaps, void>(
  NotificationTaps.new,
);
