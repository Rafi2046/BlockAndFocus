import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/notifications/notification_providers.dart';
import '../../../core/notifications/notification_service.dart';
import '../data/reminder_payload.dart';

/// A request to start (or return to) a goal's focus session.
typedef ReminderStartRequest = ({int goalId, int serial});

/// "শুরু করি" on a reminder opens the app; this turns that tap (while
/// running, or the one that launched the app) into a start request that
/// the shell carries out with the normal start flow.
class ReminderTaps extends Notifier<ReminderStartRequest?> {
  var _serial = 0;

  @override
  ReminderStartRequest? build() {
    final service = ref.watch(notificationServiceProvider);
    final sub = service.taps.listen(_handle);
    ref.onDispose(sub.cancel);
    unawaited(
      ref.read(launchTapProvider.future).then((tap) {
        if (tap != null && ref.mounted) _handle(tap);
      }),
    );
    return null;
  }

  void _handle(NotificationTap tap) {
    if (tap.actionId != ReminderPayload.start) return;
    final goalId = ReminderPayload.goalId(tap.payload);
    if (goalId == null) return;
    state = (goalId: goalId, serial: ++_serial);
  }

  void consume(int serial) {
    if (state?.serial == serial) state = null;
  }
}

final reminderTapsProvider =
    NotifierProvider<ReminderTaps, ReminderStartRequest?>(ReminderTaps.new);
