import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/hairline_row.dart';
import '../view_models/reminder_permissions.dart';

/// Notification permission and battery status, each with a way to fix it.
/// Precise alerts have their own tile (shared with the focus timer).
class ReminderStatusTiles extends ConsumerWidget {
  const ReminderStatusTiles({super.key, required this.status});

  final ReminderPermissionStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final permissions = ref.read(reminderPermissionsProvider.notifier);
    final battery = status.batteryUnrestricted;
    return Column(
      children: [
        _StatusRow(
          icon: status.notifications
              ? Icons.notifications_active_outlined
              : Icons.notifications_off_outlined,
          title: l10n.settingsNotifications,
          value: status.notifications
              ? l10n.settingsNotificationsOn
              : l10n.settingsNotificationsOff,
          onTap: permissions.openNotificationSettings,
        ),
        if (battery != null)
          _StatusRow(
            icon: battery
                ? Icons.battery_full_sharp
                : Icons.battery_alert_sharp,
            title: l10n.settingsBattery,
            value: battery
                ? l10n.settingsBatteryOk
                : l10n.settingsBatteryRestricted,
            onTap: permissions.openBatterySettings,
          ),
      ],
    );
  }
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({
    required this.icon,
    required this.title,
    required this.value,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return HairlineRow(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: context.colors.textPrimary),
          SizedBox(width: spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.textTheme.titleMedium),
                Text(
                  value,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: context.colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.open_in_new_sharp, color: context.colors.textMuted),
        ],
      ),
    );
  }
}
