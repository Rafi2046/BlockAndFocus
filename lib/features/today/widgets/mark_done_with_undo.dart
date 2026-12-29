import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/widgets/result_feedback.dart';
import '../../goals/domain/goal.dart';
import '../view_models/today_view_model.dart';

/// Marks [goal] done for today and offers undo in a snack bar, so a stray
/// tap on the box is easy to take back. (The row's undo button stays for
/// the rest of the day.)
Future<void> markDoneWithUndo(
  BuildContext context,
  TodayViewModel vm,
  Goal goal,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final l10n = context.l10n;
  if (!await runWithFeedback(context, vm.markDone(goal.id))) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(l10n.goalMarkedDone(goal.title)),
        action: SnackBarAction(
          label: l10n.goalUndo,
          onPressed: () => vm.undo(goal.id),
        ),
      ),
    );
}
