import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/router/routes.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_state.dart';
import '../view_models/today_view_model.dart';
import '../widgets/today_body.dart';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final today = ref.watch(todayViewModelProvider);
    final hasGoals = today.value?.hasNoGoals == false;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            tooltip: l10n.archivedGoalsTitle,
            icon: const Icon(Icons.inventory_2_outlined),
            onPressed: () => context.push(Routes.archived),
          ),
        ],
      ),
      body: switch (today) {
        AsyncData(:final value) => TodayBody(state: value),
        AsyncError(:final error) => ErrorState(
          failure: failureFrom(error),
          onRetry: ref.read(todayViewModelProvider.notifier).retry,
        ),
        _ => const LoadingState(),
      },
      floatingActionButton: hasGoals
          ? FloatingActionButton.extended(
              onPressed: () => context.push(Routes.goalNew),
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addGoal),
            )
          : null,
    );
  }
}
