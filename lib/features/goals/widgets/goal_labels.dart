import '../../../core/l10n/l10n.dart';
import '../domain/goal_color.dart';
import '../domain/goal_draft.dart';
import '../domain/goal_icon.dart';
import '../domain/goal_preset.dart';

/// Localized names for goal options and validation errors.
extension GoalIconLabel on GoalIcon {
  String label(AppLocalizations l10n) => switch (this) {
    GoalIcon.book => l10n.iconBook,
    GoalIcon.language => l10n.iconLanguage,
    GoalIcon.exercise => l10n.iconExercise,
    GoalIcon.study => l10n.iconStudy,
    GoalIcon.meditate => l10n.iconMeditate,
    GoalIcon.water => l10n.iconWater,
    GoalIcon.music => l10n.iconMusic,
    GoalIcon.code => l10n.iconCode,
    GoalIcon.write => l10n.iconWrite,
    GoalIcon.walk => l10n.iconWalk,
    GoalIcon.art => l10n.iconArt,
    GoalIcon.sleep => l10n.iconSleep,
  };
}

extension GoalColorLabel on GoalColor {
  String label(AppLocalizations l10n) => switch (this) {
    GoalColor.terracotta => l10n.colorTerracotta,
    GoalColor.honey => l10n.colorHoney,
    GoalColor.sage => l10n.colorSage,
    GoalColor.teal => l10n.colorTeal,
    GoalColor.sky => l10n.colorSky,
    GoalColor.slate => l10n.colorSlate,
  };
}

extension GoalPresetLabel on GoalPreset {
  String title(AppLocalizations l10n) => switch (this) {
    GoalPreset.read => l10n.presetRead,
    GoalPreset.language => l10n.presetLanguage,
    GoalPreset.exercise => l10n.presetExercise,
    GoalPreset.study => l10n.presetStudy,
  };
}

extension GoalFieldErrorMessage on GoalFieldError {
  String message(AppLocalizations l10n) => switch (this) {
    GoalFieldError.titleEmpty => l10n.errorTitleEmpty,
    GoalFieldError.titleTooLong => l10n.errorTitleTooLong(
      GoalDraft.titleMaxLength,
    ),
    GoalFieldError.minutesOutOfRange => l10n.errorMinutesRange(
      GoalDraft.minMinutes,
      GoalDraft.maxMinutes,
    ),
    GoalFieldError.noDays => l10n.errorNoDays,
  };
}
