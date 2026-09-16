import '../models/task_model.dart';

/// Local persistence for tasks.
///
/// The schema below is the real one. The storage behind it is not: everything
/// currently lives in memory so the app runs end to end before the driver is
/// wired up. Add `sqflite` and `path` to `pubspec.yaml`, open the database in
/// [init] using [createTaskTable], and swap the bodies for real queries.
class DbHelper {
  DbHelper._();

  static final DbHelper instance = DbHelper._();

  static const String databaseName = 'block_and_focus.db';
  static const int databaseVersion = 1;

  static const String taskTable = 'tasks';

  static const String createTaskTable = '''
    CREATE TABLE $taskTable (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      time INTEGER NOT NULL,
      duration_minutes INTEGER NOT NULL,
      is_completed INTEGER NOT NULL DEFAULT 0
    )
  ''';

  final List<TaskModel> _rows = [];
  int _nextId = 1;

  Future<void> init() async {}

  Future<List<TaskModel>> getTasks() async {
    return List.unmodifiable(_rows);
  }

  Future<TaskModel> insertTask(TaskModel task) async {
    final saved = task.copyWith(id: _nextId++);
    _rows.add(saved);
    return saved;
  }

  Future<void> updateTask(TaskModel task) async {
    final index = _rows.indexWhere((row) => row.id == task.id);
    if (index != -1) _rows[index] = task;
  }

  Future<void> deleteTask(int id) async {
    _rows.removeWhere((row) => row.id == id);
  }

  Future<void> close() async {
    _rows.clear();
  }
}
