import 'package:material_ui/material_ui.dart';

import '../theme/theme_context.dart';
import 'app_button.dart';
import 'kaku/kaku.dart';
import 'kaku/kaku_says.dart';
import 'state_layout.dart';

/// Shown when a screen has nothing to display yet. Kaku takes the place a
/// template would give to an icon; with [kakuLine] it says something too.
class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.title,
    required this.message,
    this.pose = KakuPose.watching,
    this.kakuLine,
    this.actionLabel,
    this.actionIcon,
    this.onAction,
  });

  final String title;
  final String message;
  final KakuPose pose;

  /// A short line in Kaku's bubble, such as "কা?".
  final String? kakuLine;
  final String? actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final label = actionLabel;
    final line = kakuLine;
    const size = 112.0;
    return StateLayout(
      art: line == null
          ? Kaku(pose: pose, size: size, ledge: true)
          : KakuSays(line: line, pose: pose, size: size, ledge: true),
      title: title,
      titleStyle: context.textStyles.hero,
      message: message,
      action: label == null
          ? null
          : AppButton(
              label: label,
              icon: actionIcon,
              variant: AppButtonVariant.signal,
              onPressed: onAction,
            ),
    );
  }
}
