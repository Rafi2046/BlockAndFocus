import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/focal_block.dart';
import '../../../core/widgets/hairline_row.dart';
import '../../../core/widgets/kaku/kaku.dart';
import '../../../core/widgets/kaku/kaku_says.dart';
import '../../../core/widgets/kaku/kaku_wire.dart';
import 'gallery_section.dart';

/// Kaku in every pose, talking, on the wire; the focal block and a row.
class KakuSection extends StatelessWidget {
  const KakuSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    return GallerySection(
      title: l10n.galleryKaku,
      children: [
        for (final pose in KakuPose.values)
          Kaku(pose: pose, size: 72, ledge: true),
        KakuSays(
          line: l10n.kakuNotStarted,
          pose: KakuPose.shouting,
          ledge: true,
        ),
        for (final value in const [0.0, 0.4, 1.0]) KakuWire(value: value),
        FocalBlock(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.galleryCardTitle, style: context.textStyles.hero),
              Text(l10n.galleryCardBody, style: context.textTheme.titleMedium),
              SizedBox(height: spacing.md),
              Wrap(
                spacing: spacing.sm,
                children: [
                  AppButton(label: l10n.galleryPrimary, onPressed: () {}),
                  AppButton(
                    label: l10n.galleryText,
                    variant: AppButtonVariant.text,
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
        HairlineRow(
          onTap: () {},
          child: Text(
            l10n.galleryCardTitle,
            style: context.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}
