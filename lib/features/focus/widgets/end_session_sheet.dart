import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_bottom_sheet.dart';
import '../../../core/widgets/app_button.dart';

/// Confirms ending a session early. Completes true to end it.
Future<bool> confirmEndSession(BuildContext context) async {
  final confirmed = await AppBottomSheet.show<bool>(
    context,
    title: context.l10n.focusEndTitle,
    child: const _EndBody(),
  );
  return confirmed ?? false;
}

class _EndBody extends StatelessWidget {
  const _EndBody();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.focusEndBody, style: context.textTheme.bodyLarge),
        SizedBox(height: spacing.xl),
        AppButton(
          label: l10n.focusKeepGoing,
          icon: Icons.play_arrow_rounded,
          expand: true,
          onPressed: () => Navigator.of(context).pop(false),
        ),
        SizedBox(height: spacing.sm),
        AppButton(
          label: l10n.focusEnd,
          icon: Icons.stop_rounded,
          variant: AppButtonVariant.secondary,
          expand: true,
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    );
  }
}
