import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_strings.dart';
import '../../core/utils/helpers.dart';
import '../../data/models/task_model.dart';
import '../../viewmodels/task_viewmodel.dart';
import '../widgets/custom_button.dart';
import 'focus_lock_screen.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  void _openFocusLock(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const FocusLockScreen(duration: Duration(minutes: 25)),
        fullscreenDialog: true,
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasks = ref.watch(taskViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.homeTitle)),
      body: SafeArea(
        child: tasks.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => _Placeholder(
            title: AppStrings.dbInitFailed,
            message: AppStrings.genericError,
            action: CustomButton(
              label: AppStrings.retry,
              variant: CustomButtonVariant.outlined,
              expanded: false,
              onPressed: () => ref.invalidate(taskViewModelProvider),
            ),
          ),
          data: (items) => items.isEmpty
              ? const _Placeholder(
                  title: AppStrings.homeEmptyTitle,
                  message: AppStrings.homeEmptyMessage,
                )
              : _TaskList(tasks: items),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: CustomButton(
          label: AppStrings.startFocus,
          icon: Icons.shield_outlined,
          onPressed: () => _openFocusLock(context),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: AppStrings.addTask,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _TaskList extends ConsumerWidget {
  const _TaskList({required this.tasks});

  final List<TaskModel> tasks;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemCount: tasks.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, index) {
        final task = tasks[index];
        return _TaskTile(
          task: task,
          onToggle: () =>
              ref.read(taskViewModelProvider.notifier).toggleCompleted(task),
        );
      },
    );
  }
}

class _TaskTile extends StatelessWidget {
  const _TaskTile({required this.task, required this.onToggle});

  final TaskModel task;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onToggle,
        leading: Icon(
          task.isCompleted ? Icons.check_circle : Icons.circle_outlined,
          color: task.isCompleted ? Theme.of(context).colorScheme.primary : null,
        ),
        title: Text(task.title),
        subtitle: Text(
          '${Helpers.formatClockTime(task.time)} · ${task.duration.inMinutes} min',
        ),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.title, required this.message, this.action});

  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: textTheme.headlineSmall, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(message, style: textTheme.bodySmall, textAlign: TextAlign.center),
            if (action != null) ...[const SizedBox(height: 24), action!],
          ],
        ),
      ),
    );
  }
}
