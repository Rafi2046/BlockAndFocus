import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_state.dart';
import '../domain/goal_draft.dart';
import '../view_models/goal_editor_state.dart';
import '../view_models/goal_editor_view_model.dart';
import '../widgets/discard_changes_sheet.dart';
import '../widgets/goal_editor_form.dart';

/// Create a goal ([goalId] null) or edit one.
class GoalEditorScreen extends ConsumerStatefulWidget {
  const GoalEditorScreen({super.key, this.goalId});

  final int? goalId;

  @override
  ConsumerState<GoalEditorScreen> createState() => _GoalEditorScreenState();
}

class _GoalEditorScreenState extends ConsumerState<GoalEditorScreen> {
  final Map<GoalField, GlobalKey> _fieldKeys = {
    for (final field in GoalField.values) field: GlobalKey(),
  };

  Future<void> _save() async {
    final vm = ref.read(goalEditorViewModelProvider(widget.goalId).notifier);
    final scroll = context.motion.resolve(context, context.motion.medium);
    final outcome = await vm.save();
    if (!mounted) return;
    switch (outcome) {
      case Saved():
        Navigator.of(context).pop();
      case Invalid(:final firstInvalid):
        final target = _fieldKeys[firstInvalid]?.currentContext;
        if (target != null && target.mounted) {
          await Scrollable.ensureVisible(
            target,
            duration: scroll,
            alignment: 0.1,
          );
        }
      case SaveFailed(:final failure):
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failure.message(context.l10n))));
      case SaveIgnored():
        break;
    }
  }

  Future<void> _confirmLeave() async {
    if (await confirmDiscardChanges(context) && mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final editor = ref.watch(goalEditorViewModelProvider(widget.goalId));
    final form = editor.value;
    return PopScope(
      canPop: form == null || !form.isDirty,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmLeave();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.goalId == null ? l10n.editorNewTitle : l10n.editorEditTitle,
          ),
        ),
        body: switch (editor) {
          AsyncData(:final value) => GoalEditorForm(
            form: value,
            fieldKeys: _fieldKeys,
          ),
          AsyncError(:final error) => ErrorState(failure: failureFrom(error)),
          _ => const LoadingState(),
        },
        bottomNavigationBar: form == null
            ? null
            : SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(context.spacing.lg),
                  child: AppButton(
                    label: l10n.editorSave,
                    icon: Icons.check_rounded,
                    expand: true,
                    isLoading: form.isSaving,
                    onPressed: _save,
                  ),
                ),
              ),
      ),
    );
  }
}
