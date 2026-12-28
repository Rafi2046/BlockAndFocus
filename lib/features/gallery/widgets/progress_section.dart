import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/utils/duration_format.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/progress_ring.dart';
import 'gallery_section.dart';

/// Static values plus one ring that steps on tap, to see the animation and
/// check it is skipped with "remove animations" on.
class ProgressSection extends StatefulWidget {
  const ProgressSection({super.key});

  @override
  State<ProgressSection> createState() => _ProgressSectionState();
}

class _ProgressSectionState extends State<ProgressSection> {
  double _value = 0.2;

  void _step() => setState(() => _value = _value >= 1 ? 0 : _value + 0.2);

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return GallerySection(
      title: context.l10n.galleryProgress,
      children: [
        const ProgressRing(value: 0, size: 96, strokeWidth: 8),
        ProgressRing(
          value: 0.6,
          size: 96,
          strokeWidth: 8,
          color: colors.streak,
        ),
        ProgressRing(
          value: 1,
          size: 96,
          strokeWidth: 8,
          color: colors.success,
          child: Icon(Icons.check_rounded, color: colors.success),
        ),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ProgressRing(
              value: _value,
              child: Text(
                const Duration(minutes: 20).toClockString(),
                style: context.textStyles.numeralSmall,
              ),
            ),
            SizedBox(height: context.spacing.sm),
            AppButton(
              label: context.l10n.actionContinue,
              variant: AppButtonVariant.secondary,
              onPressed: _step,
            ),
          ],
        ),
      ],
    );
  }
}
