import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../goals/widgets/goal_icon_badge.dart';
import '../view_models/focus_view_model.dart';
import 'focus_controls.dart';
import 'focus_timer_ring.dart';

/// The calm running/paused view: goal, ring with time left, controls.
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
        final ring = (constraints.maxWidth - spacing.xxxl * 2).clamp(
          160.0,
          300.0,
        );
        return SingleChildScrollView(
          padding: EdgeInsets.all(spacing.xl),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight - spacing.xl * 2,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    if (goal != null) ...[
                      GoalIconBadge(icon: goal.icon, color: goal.color),
                      SizedBox(height: spacing.md),
                      Text(
                        goal.title,
                        style: context.textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                    ],
                    if (view.forEarlierDay)
                      Text(
                        context.l10n.focusForDay(
                          DateFormat.MMMMEEEEd(locale)
                              .format(view.session.date.toDateTime()),
                        ),
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: context.colors.textMuted,
                        ),
                        textAlign: TextAlign.center,
                      ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: spacing.xxl),
                  child: FocusTimerRing(session: view.session, size: ring),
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
