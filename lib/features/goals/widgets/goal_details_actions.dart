import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/error/result.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/result_feedback.dart';
import '../domain/goal.dart';
import '../view_models/goal_details_view_model.dart';
import 'delete_goal_sheet.dart';

/// Archive or restore, and delete with confirmation. Leaves the screen and
/// confirms in a snack bar when the goal moves out of view.
class GoalDetailsActions extends ConsumerWidget {
  const GoalDetailsActions({super.key, required this.goal});

  final Goal goal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final vm = ref.read(goalDetailsViewModelProvider(goal.id).notifier);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    Future<void> run(Future<Result<void>> action, String notice) async {
      if (await runWithFeedback(context, action)) {
        navigator.pop();
        messenger.showSnackBar(SnackBar(content: Text(notice)));
      }
    }

    Future<void> delete() async {
      if (!await confirmDeleteGoal(context) || !context.mounted) return;
      await run(vm.delete(), l10n.goalDeletedNotice);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (goal.isArchived)
          AppButton(
            label: l10n.goalRestore,
            icon: Icons.unarchive_outlined,
            variant: AppButtonVariant.secondary,
            onPressed: () => run(vm.restore(), l10n.goalRestoredNotice),
          )
        else
          AppButton(
            label: l10n.goalArchive,
            icon: Icons.inventory_2_outlined,
            variant: AppButtonVariant.secondary,
            onPressed: () => run(vm.archive(), l10n.goalArchivedNotice),
          ),
        SizedBox(height: context.spacing.md),
        AppButton(
          label: l10n.goalDelete,
          icon: Icons.delete_outline_rounded,
          variant: AppButtonVariant.destructive,
          onPressed: delete,
        ),
      ],
    );
  }
}
