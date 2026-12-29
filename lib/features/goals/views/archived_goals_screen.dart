import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/empty_state.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/kaku/kaku.dart';
import '../../../core/widgets/loading_state.dart';
import '../../../core/widgets/result_feedback.dart';
import '../view_models/archived_goals_view_model.dart';
import '../widgets/archived_goal_tile.dart';

class ArchivedGoalsScreen extends ConsumerWidget {
  const ArchivedGoalsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final archived = ref.watch(archivedGoalsViewModelProvider);
    final vm = ref.read(archivedGoalsViewModelProvider.notifier);
    final spacing = context.spacing;

    Future<void> restore(int id) async {
      final messenger = ScaffoldMessenger.of(context);
      if (await runWithFeedback(context, vm.restore(id))) {
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.goalRestoredNotice)),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.archivedGoalsTitle)),
      body: switch (archived) {
        AsyncData(:final value) when value.isEmpty => EmptyState(
          pose: KakuPose.asleep,
          title: l10n.archivedEmptyTitle,
          message: l10n.archivedEmptyMessage,
        ),
        AsyncData(:final value) => ListView.separated(
          padding: EdgeInsets.all(spacing.screen),
          itemCount: value.length,
          separatorBuilder: (_, _) => SizedBox(height: spacing.md),
          itemBuilder: (context, index) => ArchivedGoalTile(
            goal: value[index],
            onOpen: () => context.push(Routes.goalDetails(value[index].id)),
            onRestore: () => restore(value[index].id),
          ),
        ),
        AsyncError(:final error) => ErrorState(
          failure: failureFrom(error),
          onRetry: vm.retry,
        ),
        _ => const LoadingState(),
      },
    );
  }
}
