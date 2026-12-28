import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/error/failure.dart';
import '../../../core/l10n/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_state.dart';
import '../view_models/goal_details_view_model.dart';
import '../widgets/goal_details_actions.dart';
import '../widgets/goal_summary_card.dart';
import '../widgets/last_seven_days.dart';

class GoalDetailsScreen extends ConsumerWidget {
  const GoalDetailsScreen({super.key, required this.goalId});

  final int goalId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final details = ref.watch(goalDetailsViewModelProvider(goalId));
    final goal = details.value?.goal;
    final spacing = context.spacing;
    return Scaffold(
      appBar: AppBar(
        actions: [
          if (goal != null && goal.isActive)
            IconButton(
              tooltip: l10n.goalEdit,
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => context.push(Routes.goalEdit(goal.id)),
            ),
        ],
      ),
      body: switch (details) {
        AsyncData(:final value) when value.goal != null => ListView(
          padding: EdgeInsets.all(spacing.screen),
          children: [
            GoalSummaryCard(goal: value.goal!),
            SizedBox(height: spacing.xl),
            Text(
              l10n.detailsLastSevenDays,
              style: context.textTheme.titleMedium,
            ),
            SizedBox(height: spacing.sm),
            LastSevenDays(days: value.lastSevenDays),
            SizedBox(height: spacing.xxl),
            GoalDetailsActions(goal: value.goal!),
          ],
        ),
        AsyncData() => const ErrorState(failure: NotFoundFailure()),
        AsyncError(:final error) => ErrorState(failure: failureFrom(error)),
        _ => const LoadingState(),
      },
    );
  }
}
