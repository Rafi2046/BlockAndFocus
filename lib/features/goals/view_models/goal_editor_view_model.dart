import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/error/failure.dart';
import '../../../core/error/result.dart';
import '../data/goal_repository.dart';
import '../domain/goal_color.dart';
import '../domain/goal_draft.dart';
import '../domain/goal_reminder.dart';
import '../domain/goal_icon.dart';
import '../domain/goal_preset.dart';
import 'goal_editor_state.dart';

/// Create (goal id null) or edit a goal.
class GoalEditorViewModel extends AsyncNotifier<GoalEditorState> {
  GoalEditorViewModel(this.goalId);

  final int? goalId;

  GoalRepository get _repository => ref.read(goalRepositoryProvider);

  @override
  Future<GoalEditorState> build() async {
    final id = goalId;
    if (id == null) {
      return const GoalEditorState(
        goalId: null,
        initial: GoalDraft.blank,
        draft: GoalDraft.blank,
      );
    }
    final goal = await _repository.watchGoal(id).first;
    if (goal == null) throw const FailureException(NotFoundFailure());
    final draft = GoalDraft.fromGoal(goal);
    return GoalEditorState(
      goalId: id,
      initial: draft,
      draft: draft,
      customMinutes: !GoalDraft.quickMinutes.contains(goal.targetMinutes),
    );
  }

  GoalEditorState? get _form => state.value;

  void _update(GoalDraft Function(GoalDraft draft) change) {
    final form = _form;
    if (form == null || form.isSaving) return;
    state = AsyncData(form.copyWith(draft: change(form.draft)));
  }

  void setTitle(String title) => _update((d) => d.copyWith(title: title));

  void setIcon(GoalIcon icon) => _update((d) => d.copyWith(icon: icon));

  void setColor(GoalColor color) => _update((d) => d.copyWith(color: color));

  void setReminder(GoalReminder reminder) =>
      _update((d) => d.copyWith(reminder: reminder));

  void toggleDay(int weekday) =>
      _update((d) => d.copyWith(repeatDays: d.repeatDays.toggle(weekday)));

  void selectQuickMinutes(int minutes) {
    final form = _form;
    if (form == null || form.isSaving) return;
    state = AsyncData(
      form.copyWith(
        customMinutes: false,
        draft: form.draft.copyWith(targetMinutes: () => minutes),
      ),
    );
  }

  /// Switches to the custom field, keeping the current value.
  void useCustomMinutes() {
    final form = _form;
    if (form == null || form.isSaving) return;
    state = AsyncData(form.copyWith(customMinutes: true));
  }

  /// [text] from the custom field; anything but a whole number is invalid.
  void setCustomMinutes(String text) => _update(
    (d) => d.copyWith(targetMinutes: () => int.tryParse(text.trim())),
  );

  /// [localizedTitle] is the preset's name in the user's language.
  void applyPreset(GoalPreset preset, String localizedTitle) {
    final form = _form;
    if (form == null || form.isSaving) return;
    state = AsyncData(
      form.copyWith(draft: preset.apply(localizedTitle), customMinutes: false),
    );
  }

  Future<SaveOutcome> save() async {
    final form = _form;
    if (form == null || form.isSaving) return const SaveIgnored();
    final errors = form.draft.validate();
    if (errors.isNotEmpty) {
      state = AsyncData(form.copyWith(showErrors: true));
      final first = GoalField.values.firstWhere(errors.containsKey);
      return Invalid(first);
    }
    state = AsyncData(form.copyWith(isSaving: true, showErrors: true));
    final id = form.goalId;
    final result = id == null
        ? await _repository.create(form.draft)
        : (await _repository.update(id, form.draft)).map((_) => id);
    switch (result) {
      case Ok(:final value):
        // Saved: the edits are now the baseline, so leaving won't warn.
        state = AsyncData(
          GoalEditorState(
            goalId: value,
            initial: form.draft,
            draft: form.draft,
            customMinutes: form.customMinutes,
          ),
        );
        return Saved(value);
      case Err(:final failure):
        state = AsyncData(form.copyWith(isSaving: false));
        return SaveFailed(failure);
    }
  }
}

final goalEditorViewModelProvider = AsyncNotifierProvider.autoDispose
    .family<GoalEditorViewModel, GoalEditorState, int?>(
      GoalEditorViewModel.new,
    );
