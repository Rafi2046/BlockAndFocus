import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/error/failure.dart';
import '../../../core/theme/theme_context.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/error_state.dart';
import '../../../core/widgets/loading_state.dart';
import '../view_models/reminder_debug_view_model.dart';
import '../view_models/reminder_settings_view_model.dart';
import '../widgets/debug_rows.dart';

/// Debug builds only (`/debug/reminders`): pending reminders, the last
/// one that should have fired, permissions, and controls for phone tests.
/// Developer text, deliberately not localized.
class ReminderDebugScreen extends ConsumerWidget {
  const ReminderDebugScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.read(reminderDebugProvider.notifier);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Reminders (debug)'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh_sharp),
            onPressed: () => ref.invalidate(reminderDebugProvider),
          ),
        ],
      ),
      body: switch (ref.watch(reminderDebugProvider)) {
        AsyncData(:final value) => _Report(report: value, vm: vm),
        AsyncError(:final error) => ErrorState(
          failure: UnexpectedFailure(cause: error),
          onRetry: () => ref.invalidate(reminderDebugProvider),
        ),
        _ => const LoadingState(),
      },
    );
  }
}

class _Report extends ConsumerWidget {
  const _Report({required this.report, required this.vm});

  final ReminderDebugReport report;
  final ReminderDebugViewModel vm;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final titles = {for (final g in report.snapshot.goals) g.id: g.title};
    final days = <int, List<Widget>>{};
    for (final r in report.plan) {
      days
          .putIfAbsent(r.dayNumber, () => [])
          .add(DebugPlanRow(reminder: r, titles: titles));
    }
    return ListView(
      padding: EdgeInsets.all(spacing.screen),
      children: [
        Wrap(
          spacing: spacing.sm,
          runSpacing: spacing.sm,
          children: [
            AppButton(label: 'Re-plan', onPressed: vm.replan),
            AppButton(
              label: 'Force re-plan',
              variant: AppButtonVariant.secondary,
              onPressed: () => vm.replan(force: true),
            ),
            AppButton(
              label: 'Send test',
              variant: AppButtonVariant.secondary,
              onPressed: () =>
                  ref.read(reminderSettingsActionsProvider).sendTest(),
            ),
            AppButton(
              label: 'Clear snooze + mutes',
              variant: AppButtonVariant.text,
              onPressed: vm.clearSnoozeAndMutes,
            ),
          ],
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Fast intervals'),
          subtitle: const Text(
            'Gentle 4, Normal 2, Crazy 1 min; snooze and pause 1 min. Not '
            'for Doze tests.',
          ),
          value: report.snapshot.settings.fastIntervals,
          onChanged: vm.setFast,
        ),
        DebugStatus(report: report),
        for (final MapEntry(key: day, value: rows) in days.entries) ...[
          SizedBox(height: spacing.md),
          Text(
            'Day $day (${rows.length})',
            style: context.textTheme.titleMedium,
          ),
          ...rows,
        ],
      ],
    );
  }
}
