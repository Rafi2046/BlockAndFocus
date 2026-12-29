import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/hairline_row.dart';
import '../view_models/reminder_permissions.dart';

/// Whether notifications are allowed, with a way to change it. Battery and
/// exact timing live in `ReminderOnTimeGroup`.
class ReminderStatusTiles extends ConsumerWidget {
  const ReminderStatusTiles({super.key, required this.status});

  final ReminderPermissionStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return StatusRow(
      icon: status.notifications
          ? Icons.notifications_active_outlined
          : Icons.notifications_off_outlined,
      title: l10n.settingsNotifications,
      value: status.notifications
          ? l10n.settingsNotificationsOn
          : l10n.settingsNotificationsOff,
      onTap: ref
          .read(reminderPermissionsProvider.notifier)
          .openNotificationSettings,
    );
  }
}

/// A settings row: icon, title, an optional status line, and where a tap
/// leads (a system page by default).
class StatusRow extends StatelessWidget {
  const StatusRow({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.value,
    this.trailing = Icons.open_in_new_sharp,
  });

  final IconData icon;
  final String title;
  final String? value;
  final VoidCallback onTap;
  final IconData trailing;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final value = this.value;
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
                if (value != null)
                  Text(
                    value,
                    style: context.textTheme.bodyMedium?.copyWith(
                      color: context.colors.textMuted,
                    ),
                  ),
              ],
            ),
          ),
          Icon(trailing, color: context.colors.textMuted),
        ],
      ),
    );
  }
}
