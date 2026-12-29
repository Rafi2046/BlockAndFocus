import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../view_models/today_state.dart';

/// A small date above the score ("৩টার মধ্যে ১টা হলো"), which is what
/// matters, so it's the bigger of the two.
class TodayHeader extends StatelessWidget {
  const TodayHeader({super.key, required this.state});

  final TodayState state;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = DateFormat.MMMMEEEEd(locale).format(state.date.toDateTime());
    final textTheme = context.textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            date,
            style: textTheme.labelLarge?.copyWith(
              color: context.colors.textMuted,
            ),
          ),
        ),
        if (state.items.isNotEmpty)
          Text(
            context.l10n.todaySummary(state.doneCount, state.items.length),
            style: textTheme.headlineMedium,
          ),
      ],
    );
  }
}
