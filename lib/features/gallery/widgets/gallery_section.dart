import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_context.dart';

/// A titled block in the gallery.
class GallerySection extends StatelessWidget {
  const GallerySection({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Padding(
      padding: EdgeInsets.only(bottom: spacing.xxl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(title, style: context.textTheme.headlineSmall),
          ),
          SizedBox(height: spacing.md),
          Wrap(spacing: spacing.md, runSpacing: spacing.md, children: children),
        ],
      ),
    );
  }
}
