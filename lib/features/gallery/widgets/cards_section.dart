import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_card.dart';
import 'gallery_section.dart';

class CardsSection extends StatelessWidget {
  const CardsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.galleryCardTitle, style: context.textTheme.titleMedium),
        Text(l10n.galleryCardBody, style: context.textTheme.bodyMedium),
      ],
    );
    return GallerySection(
      title: l10n.galleryCards,
      children: [
        AppCard(child: body),
        AppCard(onTap: () {}, child: body),
      ],
    );
  }
}
