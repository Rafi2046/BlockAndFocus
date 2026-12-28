import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../domain/day_history.dart';
import 'day_status_style.dart';

/// Seven days, oldest first, each with a weekday, an icon and a full
/// spoken label ("Monday: Missed").
class LastSevenDays extends StatelessWidget {
  const LastSevenDays({super.key, required this.days});

  final List<DayEntry> days;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final short = DateFormat.E(locale);
    final full = DateFormat.MMMMEEEEd(locale);
    final colors = context.colors;
    return Wrap(
      spacing: context.spacing.xs,
      runSpacing: context.spacing.sm,
      alignment: WrapAlignment.spaceBetween,
      children: [
        for (final day in days)
          Semantics(
            label: l10n.dayStatusLabel(
              full.format(day.date.toDateTime()),
              day.status.label(l10n),
            ),
            excludeSemantics: true,
            child: SizedBox(
              width: context.spacing.xxxl,
              child: Column(
                children: [
                  Text(
                    short.format(day.date.toDateTime()),
                    style: context.textTheme.labelSmall,
                    maxLines: 1,
                  ),
                  Icon(day.status.icon, color: day.status.color(colors)),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
