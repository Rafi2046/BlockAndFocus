import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_bottom_sheet.dart';
import '../../../core/widgets/app_button.dart';
import '../../reminders/view_models/reminder_permissions.dart';

/// Crazy is opt-in: shows what it means (a reminder every 10 minutes from
/// [startMinutes]) and, without precise alerts, the likely delay and a way
/// to allow them. Completes with true to choose Crazy.
Future<bool> confirmCrazy(BuildContext context, int startMinutes) async {
  final chosen = await AppBottomSheet.show<bool>(
    context,
    title: context.l10n.crazyTitle,
    child: _CrazyPreview(startMinutes: startMinutes),
  );
  return chosen ?? false;
}

class _CrazyPreview extends ConsumerWidget {
  const _CrazyPreview({required this.startMinutes});

  final int startMinutes;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final localizations = MaterialLocalizations.of(context);
    final status = ref.watch(reminderPermissionsProvider).value;
    final precise = status == null || status.exact || !status.canAllowExact;
    String time(int minutes) => localizations.formatTimeOfDay(
      TimeOfDay(hour: minutes ~/ 60 % 24, minute: minutes % 60),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.crazyBody, style: context.textTheme.bodyLarge),
        SizedBox(height: spacing.md),
        Wrap(
          spacing: spacing.md,
          runSpacing: spacing.xs,
          children: [
            for (var i = 0; i < 5; i++)
              Text(
                time(startMinutes + i * 10),
                style: context.textTheme.titleMedium,
              ),
            Text('…', style: context.textTheme.titleMedium),
          ],
        ),
        if (!precise) ...[
          SizedBox(height: spacing.lg),
          Text(
            l10n.crazyDelayNote,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colors.textMuted,
            ),
          ),
          SizedBox(height: spacing.sm),
          AppButton(
            label: l10n.crazyAllowPrecise,
            icon: Icons.alarm_on_outlined,
            variant: AppButtonVariant.secondary,
            onPressed: () => ref
                .read(reminderPermissionsProvider.notifier)
                .openExactAlarmSettings(),
          ),
        ],
        SizedBox(height: spacing.lg),
        AppButton(
          label: precise ? l10n.crazyConfirm : l10n.crazyContinue,
          expand: true,
          onPressed: () => Navigator.of(context).pop(true),
        ),
        AppButton(
          label: l10n.crazyCancel,
          variant: AppButtonVariant.text,
          expand: true,
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ],
    );
  }
}
