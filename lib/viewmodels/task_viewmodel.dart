import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/local_db/db_helper.dart';
import '../data/models/task_model.dart';

/// Override this in tests to swap in a fake database.
final dbHelperProvider = Provider<DbHelper>((ref) => DbHelper.instance);

final taskViewModelProvider =
    AsyncNotifierProvider<TaskViewModel, List<TaskModel>>(TaskViewModel.new);

/// Owns the task list. Loading and error states are carried by the
/// [AsyncValue] Riverpod wraps around the state, so there are no separate
/// `isLoading` / `errorMessage` fields to keep in sync.
class TaskViewModel extends AsyncNotifier<List<TaskModel>> {
  DbHelper get _db => ref.read(dbHelperProvider);

  @override
  Future<List<TaskModel>> build() => _db.getTasks();

  Future<void> addTask(TaskModel task) async {
    final current = _current;
    state = await AsyncValue.guard(() async {
      final saved = await _db.insertTask(task);
      return [...current, saved];
    });
  }

  Future<void> toggleCompleted(TaskModel task) async {
    final current = _current;
    final updated = task.copyWith(isCompleted: !task.isCompleted);
    state = await AsyncValue.guard(() async {
      await _db.updateTask(updated);
      return [
        for (final item in current) item.id == updated.id ? updated : item,
      ];
    });
  }

  Future<void> deleteTask(TaskModel task) async {
    final id = task.id;
    if (id == null) return;

    final current = _current;
    state = await AsyncValue.guard(() async {
      await _db.deleteTask(id);
      return current.where((item) => item.id != id).toList();
    });
  }

  List<TaskModel> get _current => state.value ?? const [];
}
