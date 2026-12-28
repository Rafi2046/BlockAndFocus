import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_bottom_sheet.dart';
import '../../../core/widgets/app_button.dart';

enum ConflictChoice { returnToActive, endAndStart }

/// Another goal's session is running: go back to it, or end it and start
/// the new one. Null when dismissed.
Future<ConflictChoice?> chooseSessionConflict(
  BuildContext context,
  String activeGoalTitle,
) => AppBottomSheet.show<ConflictChoice>(
  context,
  title: context.l10n.conflictTitle,
  child: _ConflictBody(activeGoalTitle),
);

class _ConflictBody extends StatelessWidget {
  const _ConflictBody(this.goal);

  final String goal;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    void pick(ConflictChoice choice) => Navigator.of(context).pop(choice);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.conflictBody(goal), style: context.textTheme.bodyLarge),
        SizedBox(height: spacing.xl),
        AppButton(
          label: l10n.conflictReturn,
          icon: Icons.arrow_forward_rounded,
          expand: true,
          onPressed: () => pick(ConflictChoice.returnToActive),
        ),
        SizedBox(height: spacing.sm),
        AppButton(
          label: l10n.conflictEndAndStart,
          icon: Icons.stop_rounded,
          variant: AppButtonVariant.secondary,
          expand: true,
          onPressed: () => pick(ConflictChoice.endAndStart),
        ),
      ],
    );
  }
}
