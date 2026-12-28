import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_bottom_sheet.dart';
import '../../../core/widgets/app_button.dart';
import 'gallery_section.dart';

class SheetSection extends StatelessWidget {
  const SheetSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return GallerySection(
      title: l10n.gallerySheet,
      children: [
        AppButton(
          label: l10n.galleryOpenSheet,
          variant: AppButtonVariant.secondary,
          onPressed: () => AppBottomSheet.show<void>(
            context,
            title: l10n.gallerySheetTitle,
            child: const _SheetBody(),
          ),
        ),
      ],
    );
  }
}

class _SheetBody extends StatelessWidget {
  const _SheetBody();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    void close() => Navigator.of(context).pop();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(l10n.gallerySheetBody, style: context.textTheme.bodyLarge),
        SizedBox(height: spacing.xl),
        AppButton(
          label: l10n.galleryDestructive,
          icon: Icons.delete_outline,
          variant: AppButtonVariant.destructive,
          expand: true,
          onPressed: close,
        ),
        SizedBox(height: spacing.sm),
        AppButton(
          label: l10n.actionCancel,
          variant: AppButtonVariant.text,
          expand: true,
          onPressed: close,
        ),
      ],
    );
  }
}
