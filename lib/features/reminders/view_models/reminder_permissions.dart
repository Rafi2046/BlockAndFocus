import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/notifications/notification_providers.dart';
import '../../../core/platform/system_settings.dart';

/// What the phone allows, for the settings tiles and the editor.
@immutable
final class ReminderPermissionStatus {
  const ReminderPermissionStatus({
    required this.notifications,
    required this.exact,
    required this.canAllowExact,
    required this.batteryUnrestricted,
  });

  final bool notifications;
  final bool exact;

  /// Precise alerts aren't allowed yet but could be.
  final bool canAllowExact;

  /// Null where it can't be read.
  final bool? batteryUnrestricted;
}

/// Re-read whenever the app returns from the system settings pages.
class ReminderPermissions extends AsyncNotifier<ReminderPermissionStatus> {
  @override
  Future<ReminderPermissionStatus> build() {
    final lifecycle = AppLifecycleListener(onResume: refresh);
    ref.onDispose(lifecycle.dispose);
    return _read();
  }

  Future<ReminderPermissionStatus> _read() async {
    final service = ref.read(notificationServiceProvider);
    final system = ref.read(systemSettingsProvider);
    return ReminderPermissionStatus(
      notifications: await service.areEnabled(),
      exact: await service.canScheduleExact(),
      canAllowExact: await service.canAllowExact(),
      batteryUnrestricted: await system.isIgnoringBatteryOptimizations(),
    );
  }

  Future<void> refresh() async {
    final status = await _read();
    if (ref.mounted) state = AsyncData(status);
  }

  Future<void> openNotificationSettings() =>
      ref.read(systemSettingsProvider).openNotificationSettings();

  Future<void> openExactAlarmSettings() =>
      ref.read(notificationServiceProvider).openExactAlarmSettings();

  Future<void> openBatterySettings() =>
      ref.read(systemSettingsProvider).openBatteryOptimizationSettings();
}

final reminderPermissionsProvider =
    AsyncNotifierProvider<ReminderPermissions, ReminderPermissionStatus>(
      ReminderPermissions.new,
    );
