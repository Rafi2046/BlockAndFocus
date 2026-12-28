import 'package:flutter/foundation.dart';

import '../../../core/error/failure.dart';
import '../domain/goal_draft.dart';

/// The editor's form. [initial] is what was loaded, to detect unsaved edits.
@immutable
final class GoalEditorState {
  const GoalEditorState({
    required this.goalId,
    required this.initial,
    required this.draft,
    this.customMinutes = false,
    this.showErrors = false,
    this.isSaving = false,
  });

  /// Null when creating a goal.
  final int? goalId;
  final GoalDraft initial;
  final GoalDraft draft;

  /// Whether the custom minutes field is in use instead of a quick chip.
  final bool customMinutes;

  /// Errors appear only after the first save attempt.
  final bool showErrors;
  final bool isSaving;

  bool get isNew => goalId == null;
  bool get isDirty => draft != initial;

  Map<GoalField, GoalFieldError> get visibleErrors =>
      showErrors ? draft.validate() : const {};

  GoalEditorState copyWith({
    GoalDraft? draft,
    bool? customMinutes,
    bool? showErrors,
    bool? isSaving,
  }) {
    return GoalEditorState(
      goalId: goalId,
      initial: initial,
      draft: draft ?? this.draft,
      customMinutes: customMinutes ?? this.customMinutes,
      showErrors: showErrors ?? this.showErrors,
      isSaving: isSaving ?? this.isSaving,
    );
  }
}

/// What happened when the user tapped Save.
sealed class SaveOutcome {
  const SaveOutcome();
}

final class Saved extends SaveOutcome {
  const Saved(this.goalId);

  final int goalId;
}

/// The form has errors; the view scrolls to [firstInvalid].
final class Invalid extends SaveOutcome {
  const Invalid(this.firstInvalid);

  final GoalField firstInvalid;
}

final class SaveFailed extends SaveOutcome {
  const SaveFailed(this.failure);

  final Failure failure;
}

/// A save is already running; the tap was ignored.
final class SaveIgnored extends SaveOutcome {
  const SaveIgnored();
}
