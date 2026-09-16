/// A single focus task. Immutable so the ViewModel always swaps instances
/// instead of mutating what the UI is currently rendering.
class TaskModel {
  const TaskModel({
    this.id,
    required this.title,
    required this.time,
    this.duration = const Duration(minutes: 25),
    this.isCompleted = false,
  });

  /// Null until the row has been written to the local database.
  final int? id;
  final String title;
  final DateTime time;
  final Duration duration;
  final bool isCompleted;

  TaskModel copyWith({
    int? id,
    String? title,
    DateTime? time,
    Duration? duration,
    bool? isCompleted,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      time: time ?? this.time,
      duration: duration ?? this.duration,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  factory TaskModel.fromMap(Map<String, Object?> map) {
    return TaskModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      time: DateTime.fromMillisecondsSinceEpoch(map['time'] as int),
      duration: Duration(minutes: map['duration_minutes'] as int),
      isCompleted: (map['is_completed'] as int) == 1,
    );
  }

  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id,
      'title': title,
      'time': time.millisecondsSinceEpoch,
      'duration_minutes': duration.inMinutes,
      'is_completed': isCompleted ? 1 : 0,
    };
  }

  @override
  String toString() => 'TaskModel(id: $id, title: $title, time: $time)';
}
