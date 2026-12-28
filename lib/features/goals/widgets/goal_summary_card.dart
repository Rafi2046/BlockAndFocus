import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_card.dart';
import '../domain/goal.dart';
import '../domain/weekday_set.dart';
import 'goal_icon_badge.dart';

/// Icon, title, daily target and repeat days.
class GoalSummaryCard extends StatelessWidget {
  const GoalSummaryCard({super.key, required this.goal});

  final Goal goal;

  String _repeatText(BuildContext context) {
    if (goal.repeatDays == WeekdaySet.everyDay) return context.l10n.everyDay;
    final short = DateFormat.E(Localizations.localeOf(context).toLanguageTag());
    // 2024-01-01 is a Monday, so day d of that week has ISO weekday d.
    return goal.repeatDays.days
        .map((d) => short.format(DateTime(2024, 1, d)))
        .join(', ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final spacing = context.spacing;
    final muted = context.textTheme.bodyMedium?.copyWith(
      color: context.colors.textMuted,
    );
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GoalIconBadge(icon: goal.icon, color: goal.color, size: 56),
          SizedBox(width: spacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(goal.title, style: context.textTheme.titleLarge),
                Text(l10n.goalMinutes(goal.targetMinutes), style: muted),
                Text(l10n.repeatsOn(_repeatText(context)), style: muted),
                if (goal.isArchived)
                  Padding(
                    padding: EdgeInsets.only(top: spacing.xs),
                    child: Chip(
                      avatar: const Icon(Icons.inventory_2_outlined),
                      label: Text(l10n.archivedBadge),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
