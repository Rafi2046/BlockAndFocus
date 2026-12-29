import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../view_models/focus_view_model.dart';
import 'focus_controls.dart';
import 'focus_timer.dart';

/// The running/paused view: the goal, the timer with Kaku on the wire, and
/// the controls at the bottom. Left-aligned; the digits are the focal point.
class ActiveFocusBody extends StatelessWidget {
  const ActiveFocusBody({
    super.key,
    required this.view,
    required this.onPause,
    required this.onResume,
    required this.onEnd,
  });

  final FocusView view;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onEnd;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final goal = view.goal;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            spacing.xl,
            spacing.sm,
            spacing.xl,
            spacing.xl,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight - spacing.sm - spacing.xl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (goal != null)
                      Text(goal.title, style: context.textTheme.headlineMedium),
                    if (view.forEarlierDay)
                      Text(
                        context.l10n.focusForDay(
                          DateFormat.MMMMEEEEd(locale)
                              .format(view.session.date.toDateTime()),
                        ),
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colors.textMuted,
                        ),
                      ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: spacing.xxl),
                  child: FocusTimer(session: view.session),
                ),
                FocusControls(
                  isPaused: view.session.isPaused,
                  onPause: onPause,
                  onResume: onResume,
                  onEnd: onEnd,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
