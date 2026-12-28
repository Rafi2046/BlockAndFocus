import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../domain/goal_icon.dart';
import 'goal_icon_data.dart';
import 'goal_labels.dart';
import 'selectable_tile.dart';

class IconPicker extends StatelessWidget {
  const IconPicker({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final GoalIcon selected;
  final ValueChanged<GoalIcon> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Wrap(
      spacing: context.spacing.sm,
      runSpacing: context.spacing.sm,
      children: [
        for (final icon in GoalIcon.values)
          SelectableTile(
            label: icon.label(l10n),
            selected: icon == selected,
            onTap: () => onSelected(icon),
            child: Icon(icon.data, color: context.colors.textPrimary),
          ),
      ],
    );
  }
}
