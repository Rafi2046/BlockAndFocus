import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_card.dart';
import '../domain/goal.dart';
import 'goal_icon_badge.dart';

class ArchivedGoalTile extends StatelessWidget {
  const ArchivedGoalTile({
    super.key,
    required this.goal,
    required this.onOpen,
    required this.onRestore,
  });

  final Goal goal;
  final VoidCallback onOpen;
  final VoidCallback onRestore;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    return AppCard(
      onTap: onOpen,
      child: Row(
        children: [
          GoalIconBadge(icon: goal.icon, color: goal.color),
          SizedBox(width: spacing.md),
          Expanded(
            child: Text(
              goal.title,
              style: context.textTheme.titleMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: spacing.sm),
          AppButton(
            label: context.l10n.goalRestore,
            icon: Icons.unarchive_outlined,
            variant: AppButtonVariant.text,
            onPressed: onRestore,
          ),
        ],
      ),
    );
  }
}
