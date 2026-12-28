import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_context.dart';
import '../domain/weekday_set.dart';
import 'selectable_tile.dart';

/// Seven day toggles, starting on the locale's first day of the week.
class WeekdayPicker extends StatelessWidget {
  const WeekdayPicker({
    super.key,
    required this.selected,
    required this.onToggle,
  });

  final WeekdaySet selected;
  final ValueChanged<int> onToggle;

  /// ISO weekdays in display order for [firstDayIndex] (0 = Sunday).
  static List<int> orderedDays(int firstDayIndex) {
    final first = firstDayIndex == 0 ? DateTime.sunday : firstDayIndex;
    return [for (var i = 0; i < 7; i++) (first - 1 + i) % 7 + 1];
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final short = DateFormat.E(locale);
    final full = DateFormat.EEEE(locale);
    final first = MaterialLocalizations.of(context).firstDayOfWeekIndex;
    // 2024-01-01 is a Monday: day d of that week has ISO weekday d.
    DateTime sample(int weekday) => DateTime(2024, 1, weekday);
    return Wrap(
      spacing: context.spacing.xs,
      runSpacing: context.spacing.xs,
      children: [
        for (final day in orderedDays(first))
          SelectableTile(
            label: full.format(sample(day)),
            selected: selected.contains(day),
            circle: true,
            // Smallest allowed, so all seven fit one row on most phones.
            size: context.spacing.minTouchTarget,
            fillWhenSelected: true,
            onTap: () => onToggle(day),
            // Long names (বৃহস্পতি) shrink to fit instead of touching the edge.
            child: Padding(
              padding: EdgeInsets.all(context.spacing.xs),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  short.format(sample(day)),
                  style: context.textTheme.labelMedium?.copyWith(
                    color: selected.contains(day)
                        ? context.colors.onPrimary
                        : context.colors.textPrimary,
                  ),
                  maxLines: 1,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
