import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/clock_format.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/hairline_row.dart';
import '../../reminders/view_models/reminder_permissions.dart';
import '../../reminders/view_models/reminder_settings_view_model.dart';
import '../../reminders/widgets/reminders_denied_note.dart';
import '../domain/goal_reminder.dart';
import '../domain/reminder_intensity.dart';
import 'crazy_preview_sheet.dart';
import 'intensity_picker.dart';

/// The editor's reminder settings: on/off, start time, and how often.
class ReminderSection extends ConsumerWidget {
  const ReminderSection({
    super.key,
    required this.reminder,
    required this.onChanged,
  });

  final GoalReminder reminder;
  final ValueChanged<GoalReminder> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final denied =
        ref.watch(reminderPermissionsProvider).value?.notifications == false;
    final masterOff =
        ref.watch(reminderSettingsProvider).value?.masterEnabled == false;
    final start = TimeOfDay(
      hour: reminder.startMinutes ~/ 60,
      minute: reminder.startMinutes % 60,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (denied) const RemindersDeniedNote(),
        HairlineRow(
          child: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.reminderSwitch),
            subtitle: Text(
              masterOff ? l10n.reminderMasterOff : l10n.reminderSwitchBody,
            ),
            value: reminder.enabled,
            onChanged: (on) => onChanged(reminder.copyWith(enabled: on)),
          ),
        ),
        if (reminder.enabled) ...[
          HairlineRow(
            onTap: () => _pickStart(context, start),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.reminderStartTime,
                    style: context.textTheme.titleMedium,
                  ),
                ),
                Text(
                  context.clock(reminder.startMinutes),
                  style: context.textTheme.titleMedium,
                ),
                SizedBox(width: context.spacing.xs),
                Icon(Icons.schedule_sharp, color: context.colors.textMuted),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: context.spacing.md),
            child: Text(
              l10n.reminderIntensityLabel,
              style: context.textTheme.labelLarge,
            ),
          ),
          IntensityPicker(
            selected: reminder.intensity,
            onSelected: (intensity) => _pickIntensity(context, intensity),
          ),
        ],
      ],
    );
  }

  Future<void> _pickStart(BuildContext context, TimeOfDay start) async {
    final picked = await showTimePicker(context: context, initialTime: start);
    if (picked == null) return;
    onChanged(
      reminder.copyWith(startMinutes: picked.hour * 60 + picked.minute),
    );
  }

  Future<void> _pickIntensity(
    BuildContext context,
    ReminderIntensity intensity,
  ) async {
    if (intensity == reminder.intensity) return;
    if (intensity == ReminderIntensity.crazy &&
        !await confirmCrazy(context, reminder.startMinutes)) {
      return;
    }
    onChanged(reminder.copyWith(intensity: intensity));
  }
}
