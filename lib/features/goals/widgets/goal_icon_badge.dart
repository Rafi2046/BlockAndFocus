import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme_context.dart';
import '../domain/goal_color.dart';
import '../domain/goal_icon.dart';
import 'goal_icon_data.dart';

/// A goal's icon on its accent fill.
class GoalIconBadge extends StatelessWidget {
  const GoalIconBadge({
    super.key,
    required this.icon,
    required this.color,
    this.size = 48,
  });

  final GoalIcon icon;
  final GoalColor color;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tone = context.accents.of(color.name);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tone.fill,
        borderRadius: context.radii.mdAll,
      ),
      child: Icon(icon.data, color: tone.ink, size: size * 0.55),
    );
  }
}
