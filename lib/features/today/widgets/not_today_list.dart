import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/time/local_date.dart';
import '../../../core/widgets/app_card.dart';
import '../../goals/domain/goal.dart';
import '../../goals/widgets/goal_icon_badge.dart';

/// Active goals that rest today, each with its next scheduled day.
class NotTodayList extends StatelessWidget {
  const NotTodayList({
    super.key,
    required this.goals,
    required this.today,
    required this.onOpen,
  });

  final List<Goal> goals;
  final LocalDate today;
  final ValueChanged<Goal> onOpen;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final weekday = DateFormat.EEEE(locale);
    final spacing = context.spacing;
    return Column(
      children: [
        for (final goal in goals)
          Padding(
            padding: EdgeInsets.only(bottom: spacing.md),
            child: AppCard(
              onTap: () => onOpen(goal),
              child: Row(
                children: [
                  GoalIconBadge(icon: goal.icon, color: goal.color),
                  SizedBox(width: spacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(goal.title, style: context.textTheme.titleMedium),
                        if (goal.nextScheduledAfter(today) case final next?)
                          Text(
                            context.l10n.todayNextOn(
                              weekday.format(next.toDateTime()),
                            ),
                            style: context.textTheme.bodyMedium?.copyWith(
                              color: context.colors.textMuted,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
