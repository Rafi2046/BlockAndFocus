import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_bottom_sheet.dart';
import '../../../core/widgets/app_button.dart';

/// Explains the end-of-session alert before the system asks. Returns true to
/// allow, false for "Not now", null when dismissed.
Future<bool?> explainNotifications(BuildContext context) {
  final l10n = context.l10n;
  return AppBottomSheet.show<bool>(
    context,
    title: l10n.permTitle,
    child: Builder(
      builder: (context) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.permBody, style: context.textTheme.bodyMedium),
          SizedBox(height: context.spacing.lg),
          AppButton(
            label: l10n.permAllow,
            icon: Icons.notifications_active_outlined,
            expand: true,
            onPressed: () => Navigator.of(context).pop(true),
          ),
          SizedBox(height: context.spacing.sm),
          AppButton(
            label: l10n.permNotNow,
            variant: AppButtonVariant.text,
            expand: true,
            onPressed: () => Navigator.of(context).pop(false),
          ),
        ],
      ),
    ),
  );
}
