import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../domain/goal_preset.dart';
import 'goal_icon_data.dart';
import 'goal_labels.dart';

class PresetRow extends StatelessWidget {
  const PresetRow({super.key, required this.onSelected});

  final void Function(GoalPreset preset, String title) onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Wrap(
      spacing: context.spacing.sm,
      runSpacing: context.spacing.sm,
      children: [
        for (final preset in GoalPreset.values)
          ActionChip(
            avatar: Icon(preset.icon.data),
            label: Text(preset.title(l10n)),
            onPressed: () => onSelected(preset, preset.title(l10n)),
          ),
      ],
    );
  }
}
