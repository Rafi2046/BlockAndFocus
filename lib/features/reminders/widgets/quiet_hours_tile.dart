import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/hairline_row.dart';
import '../domain/quiet_hours.dart';
import '../view_models/reminder_settings_view_model.dart';

/// Quiet hours: when Kaku stays silent. May cross midnight.
class QuietHoursTile extends ConsumerWidget {
  const QuietHoursTile({super.key, required this.quiet});

  final QuietHours quiet;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final format = MaterialLocalizations.of(context).formatTimeOfDay;
    String time(int minutes) =>
        format(TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: EdgeInsets.only(bottom: context.spacing.xs),
          child: Text(
            l10n.settingsQuietBody(time(quiet.start), time(quiet.end)),
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.textMuted,
            ),
          ),
        ),
        _TimeRow(
          label: l10n.settingsQuietFrom,
          value: time(quiet.start),
          onTap: () => _pick(context, ref, start: true),
        ),
        _TimeRow(
          label: l10n.settingsQuietTo,
          value: time(quiet.end),
          onTap: () => _pick(context, ref, start: false),
        ),
      ],
    );
  }

  Future<void> _pick(
    BuildContext context,
    WidgetRef ref, {
    required bool start,
  }) async {
    final current = start ? quiet.start : quiet.end;
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current ~/ 60, minute: current % 60),
    );
    if (picked == null || !context.mounted) return;
    final minutes = picked.hour * 60 + picked.minute;
    final next = start
        ? QuietHours(start: minutes, end: quiet.end)
        : QuietHours(start: quiet.start, end: minutes);
    final saved = await ref
        .read(reminderSettingsActionsProvider)
        .setQuietHours(next);
    if (!saved && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.settingsQuietSame)));
    }
  }
}

class _TimeRow extends StatelessWidget {
  const _TimeRow({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return HairlineRow(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(child: Text(label, style: context.textTheme.bodyLarge)),
          Text(value, style: context.textTheme.titleMedium),
          SizedBox(width: context.spacing.xs),
          Icon(Icons.schedule_sharp, color: context.colors.textMuted),
        ],
      ),
    );
  }
}
