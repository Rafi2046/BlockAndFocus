import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/app_button.dart';
import 'gallery_section.dart';

class ButtonsSection extends StatelessWidget {
  const ButtonsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    void noop() {}
    return GallerySection(
      title: l10n.galleryButtons,
      children: [
        AppButton(
          label: l10n.galleryPrimary,
          icon: Icons.play_arrow_sharp,
          onPressed: noop,
        ),
        AppButton(
          label: l10n.galleryPrimary,
          icon: Icons.play_arrow_sharp,
          variant: AppButtonVariant.signal,
          onPressed: noop,
        ),
        AppButton(
          label: l10n.galleryDestructive,
          icon: Icons.delete_outline,
          variant: AppButtonVariant.destructive,
          onPressed: noop,
        ),
        AppButton(
          label: l10n.gallerySecondary,
          variant: AppButtonVariant.secondary,
          onPressed: noop,
        ),
        AppButton(
          label: l10n.galleryText,
          variant: AppButtonVariant.text,
          onPressed: noop,
        ),
        AppButton(
          label: l10n.galleryLoadingButton,
          isLoading: true,
          onPressed: noop,
        ),
        AppButton(label: l10n.galleryDisabled, onPressed: null),
        AppButton(
          label: l10n.galleryDisabled,
          variant: AppButtonVariant.secondary,
          onPressed: null,
        ),
        AppButton(label: l10n.galleryPrimary, expand: true, onPressed: noop),
      ],
    );
  }
}
