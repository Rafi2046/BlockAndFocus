import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_context.dart';

/// A titled group of settings.
class SettingsSection extends StatelessWidget {
  const SettingsSection({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: context.textTheme.titleMedium),
          SizedBox(height: spacing.sm),
          child,
        ],
      ),
    );
  }
}
