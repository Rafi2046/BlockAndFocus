import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/time_display.dart';
import 'gallery_section.dart';

/// Every text role with the current language's sample, then long copy and
/// conjunct-heavy Bangla, ellipsized at one line to reveal any clipping.
class TypographySection extends StatelessWidget {
  const TypographySection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final t = context.textTheme;
    final sample = l10n.galleryCardTitle;
    final roles = <(String, TextStyle?)>[
      ('displayLarge', t.displayLarge),
      ('headlineMedium', t.headlineMedium),
      ('titleLarge', t.titleLarge),
      ('titleMedium', t.titleMedium),
      ('bodyLarge', t.bodyLarge),
      ('bodyMedium', t.bodyMedium),
      ('labelLarge', t.labelLarge),
      ('bodySmall', t.bodySmall),
    ];
    return GallerySection(
      title: l10n.galleryTypography,
      children: [
        for (final (role, style) in roles)
          _Sample(role: role, text: '$sample ১২৩ 123', style: style),
        Text(l10n.gallerySampleLong, style: t.bodyLarge),
        Text(l10n.gallerySampleConjuncts, style: t.headlineMedium),
        Text(l10n.gallerySampleConjuncts, style: t.bodyLarge),
        Text(
          l10n.gallerySampleConjuncts,
          style: t.titleMedium,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text('০১২৩৪৫৬৭৮৯ 0123456789', style: context.textStyles.numeral),
        // Fixed-width digit cells: these rows line up in every locale.
        for (final seconds in const [1111, 1438, 3725])
          FittedBox(child: TimeDisplay(seconds: seconds)),
      ],
    );
  }
}

class _Sample extends StatelessWidget {
  const _Sample({required this.role, required this.text, required this.style});

  final String role;
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(role, style: context.textTheme.labelSmall),
        Text(text, style: style, maxLines: 1, overflow: TextOverflow.ellipsis),
      ],
    );
  }
}
