import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/notifications/notification_providers.dart';
import '../../../core/settings/settings_repository.dart';
import 'timer_alerts.dart';

/// Asks for the notification permission once, in context, before the first
/// focus session. The timer works the same whether it is granted or not.
class NotificationPermission {
  NotificationPermission(this._ref);

  final Ref _ref;

  SettingsRepository get _settings => _ref.read(settingsRepositoryProvider);

  /// True when the in-app explanation should be shown first.
  Future<bool> shouldAsk() async {
    if (_settings.read(SettingsRepository.notificationsAskedKey) != null) {
      return false;
    }
    return !await _ref.read(notificationServiceProvider).areEnabled();
  }

  /// Records the answer to the explanation; on yes, shows the system prompt.
  Future<void> answer({required bool allow}) async {
    await _settings.write(SettingsRepository.notificationsAskedKey, 'yes');
    if (!allow) return;
    final granted = await _ref
        .read(notificationServiceProvider)
        .requestPermission();
    if (granted) await _ref.read(timerAlertsProvider.notifier).refresh();
  }
}

final notificationPermissionProvider = Provider<NotificationPermission>(
  NotificationPermission.new,
);
