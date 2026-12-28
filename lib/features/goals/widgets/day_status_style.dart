import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/app_colors.dart';
import '../domain/day_history.dart';

/// Each status has its own icon, so history never relies on color alone.
extension DayStatusStyle on DayStatus {
  IconData get icon => switch (this) {
    DayStatus.completed => Icons.check_circle_rounded,
    DayStatus.missed => Icons.cancel_outlined,
    DayStatus.pending => Icons.radio_button_unchecked_rounded,
    DayStatus.restDay => Icons.bedtime_outlined,
    DayStatus.beforeStart => Icons.remove_rounded,
    DayStatus.noRecord => Icons.more_horiz_rounded,
  };

  Color color(AppColors colors) => switch (this) {
    DayStatus.completed => colors.success,
    DayStatus.missed => colors.dangerInk,
    DayStatus.pending => colors.textPrimary,
    _ => colors.textMuted,
  };

  String label(AppLocalizations l10n) => switch (this) {
    DayStatus.completed => l10n.statusCompleted,
    DayStatus.missed => l10n.statusMissed,
    DayStatus.pending => l10n.statusPending,
    DayStatus.restDay => l10n.statusRestDay,
    DayStatus.beforeStart => l10n.statusBeforeStart,
    DayStatus.noRecord => l10n.statusNoRecord,
  };
}
