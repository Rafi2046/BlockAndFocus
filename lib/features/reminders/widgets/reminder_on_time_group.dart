import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme_context.dart';
import '../../settings/view_models/precise_alerts.dart';
import '../view_models/reminder_permissions.dart';
import 'reminder_status_tiles.dart';

/// "Reminders on time": battery, exact timing and the per-phone help, as
/// one group with one summary line, so they read as a single thing to check
/// rather than three separate problems.
class ReminderOnTimeGroup extends ConsumerWidget {
  const ReminderOnTimeGroup({super.key, required this.status});

  final ReminderPermissionStatus status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final permissions = ref.read(reminderPermissionsProvider.notifier);
    // Watched (not just read) so its resume check re-arms the timer alert
    // as exact after the user allows it.
    final offerExact = ref.watch(preciseAlertsProvider).value ?? false;
    final battery = status.batteryUnrestricted;
    final showExact = offerExact || status.exact;
    final needsLook = battery == false || offerExact;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.settingsOnTime, style: context.textTheme.labelLarge),
        Text(
          needsLook ? l10n.settingsOnTimeCheck : l10n.settingsOnTimeOk,
          style: context.textTheme.bodyMedium?.copyWith(
            color: context.colors.textMuted,
          ),
        ),
        SizedBox(height: context.spacing.xs),
        if (battery != null)
          StatusRow(
            icon: Icons.battery_std_outlined,
            title: l10n.settingsBattery,
            value: battery
                ? l10n.settingsBatteryOk
                : l10n.settingsBatteryLimited,
            onTap: permissions.openBatterySettings,
          ),
        if (showExact)
          StatusRow(
            icon: Icons.alarm_outlined,
            title: l10n.settingsExact,
            value: offerExact ? l10n.settingsExactOff : l10n.settingsExactOn,
            onTap: () =>
                ref.read(preciseAlertsProvider.notifier).openSystemSettings(),
          ),
        StatusRow(
          icon: Icons.help_outline_sharp,
          title: l10n.settingsBatteryHelp,
          trailing: Icons.chevron_right_sharp,
          onTap: () => context.push(Routes.batteryHelp),
        ),
      ],
    );
  }
}
