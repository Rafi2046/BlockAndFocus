import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/notifications/notification_providers.dart';
import '../../focus/view_models/timer_alerts.dart';

/// Whether to offer "Precise end alerts": true while exact alarms could be
/// allowed but aren't. Checked again whenever the app returns to the
/// foreground (e.g. from the system page), and a pending alert is then
/// rescheduled so it becomes exact.
class PreciseAlerts extends AsyncNotifier<bool> {
  @override
  Future<bool> build() {
    final lifecycle = AppLifecycleListener(onResume: _recheck);
    ref.onDispose(lifecycle.dispose);
    return _offer();
  }

  Future<bool> _offer() =>
      ref.read(notificationServiceProvider).canAllowExact();

  Future<void> _recheck() async {
    final before = state.value;
    final offer = await _offer();
    if (!ref.mounted) return;
    state = AsyncData(offer);
    if (before == true && !offer) {
      await ref.read(timerAlertsProvider.notifier).refresh();
    }
  }

  Future<void> openSystemSettings() =>
      ref.read(notificationServiceProvider).openExactAlarmSettings();
}

final preciseAlertsProvider = AsyncNotifierProvider<PreciseAlerts, bool>(
  PreciseAlerts.new,
);
