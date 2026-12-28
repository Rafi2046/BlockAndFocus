import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/streak_badge.dart';
import 'gallery_section.dart';

class StreakSection extends StatelessWidget {
  const StreakSection({super.key});

  @override
  Widget build(BuildContext context) {
    return GallerySection(
      title: context.l10n.galleryStreak,
      children: const [
        StreakBadge(days: 0, isActive: false),
        StreakBadge(days: 1, isActive: true),
        StreakBadge(days: 12, isActive: false),
        StreakBadge(days: 365, isActive: true),
      ],
    );
  }
}
