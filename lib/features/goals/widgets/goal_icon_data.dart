import 'package:material_ui/material_ui.dart';

import '../domain/goal_icon.dart';

/// The Material icon for each stored [GoalIcon].
extension GoalIconData on GoalIcon {
  IconData get data => switch (this) {
    GoalIcon.book => Icons.menu_book_rounded,
    GoalIcon.language => Icons.translate_rounded,
    GoalIcon.exercise => Icons.fitness_center_rounded,
    GoalIcon.study => Icons.school_rounded,
    GoalIcon.meditate => Icons.self_improvement_rounded,
    GoalIcon.water => Icons.water_drop_rounded,
    GoalIcon.music => Icons.music_note_rounded,
    GoalIcon.code => Icons.code_rounded,
    GoalIcon.write => Icons.edit_note_rounded,
    GoalIcon.walk => Icons.directions_walk_rounded,
    GoalIcon.art => Icons.brush_rounded,
    GoalIcon.sleep => Icons.bedtime_rounded,
  };
}
