import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/hairline_row.dart';
import '../view_models/reminder_permissions.dart';
import '../view_models/reminder_settings_view_model.dart';
import 'quiet_hours_tile.dart';
import 'reminder_on_time_group.dart';
import 'reminder_status_tiles.dart';
import 'reminders_denied_note.dart';

/// Settings → Reminders: master switch, quiet hours, what the phone
/// allows, a test reminder and battery help.
class ReminderSettingsSection extends ConsumerWidget {
  const ReminderSettingsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final settings = ref.watch(reminderSettingsProvider).value;
    final status = ref.watch(reminderPermissionsProvider).value;
    if (settings == null) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (status != null && !status.notifications)
          const RemindersDeniedNote(),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.settingsRemindersMaster),
          subtitle: Text(l10n.settingsRemindersMasterBody),
          value: settings.masterEnabled,
          onChanged: ref.read(reminderSettingsActionsProvider).setMaster,
        ),
        if (settings.masterEnabled) ...[
          SizedBox(height: context.spacing.md),
          Text(l10n.settingsQuietHours, style: context.textTheme.labelLarge),
          QuietHoursTile(quiet: settings.quietHours),
        ],
        SizedBox(height: context.spacing.md),
        if (status != null) ReminderStatusTiles(status: status),
        HairlineRow(
          onTap: () => _sendTest(context, ref),
          child: _Link(
            icon: Icons.notifications_outlined,
            label: l10n.settingsTestReminder,
          ),
        ),
        if (status != null) ...[
          SizedBox(height: context.spacing.xl),
          ReminderOnTimeGroup(status: status),
        ],
      ],
    );
  }

  Future<void> _sendTest(BuildContext context, WidgetRef ref) async {
    await ref.read(reminderSettingsActionsProvider).sendTest();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(context.l10n.settingsTestSent)));
  }
}

class _Link extends StatelessWidget {
  const _Link({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: context.colors.textPrimary),
        SizedBox(width: context.spacing.md),
        Expanded(child: Text(label, style: context.textTheme.titleMedium)),
      ],
    );
  }
}
