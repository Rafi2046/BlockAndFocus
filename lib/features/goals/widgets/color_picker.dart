import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../domain/goal_color.dart';
import 'goal_labels.dart';
import 'selectable_tile.dart';

class ColorPicker extends StatelessWidget {
  const ColorPicker({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final GoalColor selected;
  final ValueChanged<GoalColor> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Wrap(
      spacing: context.spacing.sm,
      runSpacing: context.spacing.sm,
      children: [
        for (final color in GoalColor.values)
          SelectableTile(
            label: color.label(l10n),
            selected: color == selected,
            circle: true,
            background: context.accents.of(color.name).fill,
            onTap: () => onSelected(color),
            child: Icon(
              Icons.circle,
              color: context.accents.of(color.name).ink,
              size: context.spacing.xl,
            ),
          ),
      ],
    );
  }
}
