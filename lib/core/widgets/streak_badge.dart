import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme/theme_context.dart';

/// The streak count with a flame. When today's goal is not done yet the
/// badge turns muted and the flame becomes an outline, so the state never
/// rests on color alone.
class StreakBadge extends StatelessWidget {
  const StreakBadge({super.key, required this.days, required this.isActive});

  final int days;

  /// Whether today's goal is already completed.
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final count = NumberFormat.decimalPattern(locale).format(days);
    final background = isActive ? colors.streak : colors.surfaceMuted;
    final foreground = isActive ? colors.onStreak : colors.textMuted;

    return Semantics(
      label: l10n.streakBadgeLabel(l10n.streakDays(days)),
      hint: isActive ? null : l10n.streakInactiveHint,
      excludeSemantics: true,
      child: Container(
        constraints: BoxConstraints(minHeight: spacing.minTouchTarget),
        padding: EdgeInsets.symmetric(
          horizontal: spacing.lg,
          vertical: spacing.xs,
        ),
        decoration: BoxDecoration(
          color: background,
          borderRadius: context.radii.pillAll,
          border: isActive ? null : Border.all(color: colors.outline),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isActive
                  ? Icons.local_fire_department
                  : Icons.local_fire_department_outlined,
              color: foreground,
            ),
            SizedBox(width: spacing.xs),
            Text(
              count,
              style: context.textStyles.numeralSmall.copyWith(
                color: foreground,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
