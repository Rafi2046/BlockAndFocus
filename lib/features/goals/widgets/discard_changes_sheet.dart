import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_bottom_sheet.dart';
import '../../../core/widgets/app_button.dart';

/// Asks before throwing away unsaved edits. Completes true to discard.
Future<bool> confirmDiscardChanges(BuildContext context) async {
  final l10n = context.l10n;
  final discard = await AppBottomSheet.show<bool>(
    context,
    title: l10n.discardTitle,
    child: const _DiscardBody(),
  );
  return discard ?? false;
}

class _DiscardBody extends StatelessWidget {
  const _DiscardBody();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.discardBody, style: context.textTheme.bodyLarge),
        SizedBox(height: spacing.xl),
        AppButton(
          label: l10n.discardConfirm,
          icon: Icons.delete_outline_rounded,
          variant: AppButtonVariant.destructive,
          expand: true,
          onPressed: () => Navigator.of(context).pop(true),
        ),
        SizedBox(height: spacing.sm),
        AppButton(
          label: l10n.keepEditing,
          variant: AppButtonVariant.text,
          expand: true,
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ],
    );
  }
}
