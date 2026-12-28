import 'package:material_ui/material_ui.dart';

import '../theme/theme_context.dart';
import 'app_button.dart';
import 'state_layout.dart';

/// Shown when a screen has nothing to display yet.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    required this.message,
    this.icon = Icons.wb_sunny_outlined,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String message;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final label = actionLabel;
    return StateLayout(
      icon: Icon(icon, color: context.colors.streakInk),
      title: title,
      message: message,
      action: label == null
          ? null
          : AppButton(label: label, onPressed: onAction),
    );
  }
}
