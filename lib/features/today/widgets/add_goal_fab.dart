import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../view_models/today_view_model.dart';

/// "Add goal", shown on the Today tab once a goal exists (the empty state has
/// its own button). Lives in the shell's Scaffold so snack bars, which show
/// there, push it up instead of covering it.
class AddGoalFab extends ConsumerWidget {
  const AddGoalFab({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hasGoals = ref.watch(
      todayViewModelProvider.select(
        (today) => today.value?.hasNoGoals == false,
      ),
    );
    if (!hasGoals) return const SizedBox.shrink();
    return FloatingActionButton.extended(
      onPressed: () => context.push(Routes.goalNew),
      icon: const Icon(Icons.add_rounded),
      label: Text(context.l10n.addGoal),
    );
  }
}
