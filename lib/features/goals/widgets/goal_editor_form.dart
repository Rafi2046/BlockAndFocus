import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../domain/goal_draft.dart';
import '../view_models/goal_editor_state.dart';
import '../view_models/goal_editor_view_model.dart';
import 'color_picker.dart';
import 'editor_section.dart';
import 'goal_labels.dart';
import 'icon_picker.dart';
import 'minutes_picker.dart';
import 'preset_row.dart';
import 'reminder_section.dart';
import 'title_field.dart';
import 'weekday_picker.dart';

/// The editor's fields. [fieldKeys] let the screen scroll to an error.
class GoalEditorForm extends ConsumerWidget {
  const GoalEditorForm({
    super.key,
    required this.form,
    required this.fieldKeys,
  });

  final GoalEditorState form;
  final Map<GoalField, GlobalKey> fieldKeys;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final vm = ref.read(goalEditorViewModelProvider(form.goalId).notifier);
    final draft = form.draft;
    final errors = form.visibleErrors;
    String? errorFor(GoalField field) => errors[field]?.message(l10n);

    // Not a lazy list: every field must exist so Save can scroll to it.
    return SingleChildScrollView(
      padding: EdgeInsets.all(context.spacing.screen),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (form.isNew)
            EditorSection(
              label: l10n.editorPresets,
              child: PresetRow(onSelected: vm.applyPreset),
            ),
          EditorSection(
            key: fieldKeys[GoalField.title],
            label: l10n.fieldTitle,
            error: errorFor(GoalField.title),
            child: TitleField(
              value: draft.title,
              onChanged: vm.setTitle,
              hasError: errors.containsKey(GoalField.title),
            ),
          ),
          EditorSection(
            label: l10n.fieldIcon,
            child: IconPicker(selected: draft.icon, onSelected: vm.setIcon),
          ),
          EditorSection(
            label: l10n.fieldColor,
            child: ColorPicker(selected: draft.color, onSelected: vm.setColor),
          ),
          EditorSection(
            key: fieldKeys[GoalField.minutes],
            label: l10n.fieldMinutes,
            error: errorFor(GoalField.minutes),
            child: MinutesPicker(
              minutes: draft.targetMinutes,
              custom: form.customMinutes,
              onQuick: vm.selectQuickMinutes,
              onCustom: vm.useCustomMinutes,
              onCustomChanged: vm.setCustomMinutes,
            ),
          ),
          EditorSection(
            key: fieldKeys[GoalField.days],
            label: l10n.fieldDays,
            error: errorFor(GoalField.days),
            child: WeekdayPicker(
              selected: draft.repeatDays,
              onToggle: vm.toggleDay,
            ),
          ),
          EditorSection(
            label: l10n.reminderSection,
            child: ReminderSection(
              reminder: draft.reminder,
              onChanged: vm.setReminder,
            ),
          ),
        ],
      ),
    );
  }
}
