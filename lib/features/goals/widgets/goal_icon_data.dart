import 'package:material_ui/material_ui.dart';

import '../domain/goal_icon.dart';

/// The Material icon for each stored [GoalIcon].
extension GoalIconData on GoalIcon {
  IconData get data => switch (this) {
    GoalIcon.book => Icons.menu_book_sharp,
    GoalIcon.language => Icons.translate_sharp,
    GoalIcon.exercise => Icons.fitness_center_sharp,
    GoalIcon.study => Icons.school_sharp,
    GoalIcon.meditate => Icons.self_improvement_sharp,
    GoalIcon.water => Icons.water_drop_sharp,
    GoalIcon.music => Icons.music_note_sharp,
    GoalIcon.code => Icons.code_sharp,
    GoalIcon.write => Icons.edit_note_sharp,
    GoalIcon.walk => Icons.directions_walk_sharp,
    GoalIcon.art => Icons.brush_sharp,
    GoalIcon.sleep => Icons.bedtime_sharp,
  };
}
