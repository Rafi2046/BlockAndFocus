import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../view_models/today_state.dart';

/// The localized date and "x of y done".
class TodayHeader extends StatelessWidget {
  const TodayHeader({super.key, required this.state});

  final TodayState state;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = DateFormat.MMMMEEEEd(locale).format(state.date.toDateTime());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(date, style: context.textTheme.headlineSmall),
        ),
        if (state.items.isNotEmpty)
          Text(
            context.l10n.todaySummary(state.doneCount, state.items.length),
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colors.textMuted,
            ),
          ),
      ],
    );
  }
}
