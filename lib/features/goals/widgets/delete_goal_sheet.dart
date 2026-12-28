import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_bottom_sheet.dart';
import '../../../core/widgets/app_button.dart';

/// Confirms a delete. Completes true when the user confirms.
Future<bool> confirmDeleteGoal(BuildContext context) async {
  final confirmed = await AppBottomSheet.show<bool>(
    context,
    title: context.l10n.deleteGoalTitle,
    child: const _DeleteBody(),
  );
  return confirmed ?? false;
}

class _DeleteBody extends StatelessWidget {
  const _DeleteBody();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.deleteGoalBody, style: context.textTheme.bodyLarge),
        SizedBox(height: spacing.xl),
        AppButton(
          label: l10n.goalDelete,
          icon: Icons.delete_outline_rounded,
          variant: AppButtonVariant.destructive,
          expand: true,
          onPressed: () => Navigator.of(context).pop(true),
        ),
        SizedBox(height: spacing.sm),
        AppButton(
          label: l10n.actionCancel,
          variant: AppButtonVariant.text,
          expand: true,
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ],
    );
  }
}
