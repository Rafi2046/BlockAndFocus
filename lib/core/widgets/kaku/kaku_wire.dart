import 'package:material_ui/material_ui.dart';

import '../../theme/theme_context.dart';
import 'kaku.dart';
import 'kaku_painter.dart';

/// A power line between two poles with Kaku perched on it. As [value] goes
/// from 0 to 1 the covered stretch fills with signal yellow and Kaku walks
/// toward the far pole: the focus timer's progress. Decorative: the time
/// itself is announced by the timer.
class KakuWire extends StatelessWidget {
  const KakuWire({
    super.key,
    required this.value,
    this.pose = KakuPose.watching,
    this.kakuSize = 64,
  });

  /// Progress, clamped to 0-1.
  final double value;
  final KakuPose pose;
  final double kakuSize;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;
    final progress = value.clamp(0.0, 1.0);
    final kakuHeight =
        kakuSize * KakuPainter.box.height / KakuPainter.box.width;
    final pole = spacing.xs + 2;
    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final wireY = kakuHeight - kakuSize * 0.06;
          final span = width - kakuSize;
          return SizedBox(
            height: kakuHeight + spacing.xxxl,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                for (final left in [spacing.lg, width - spacing.lg - pole])
                  Positioned(
                    left: left,
                    top: wireY - spacing.xl,
                    width: pole,
                    bottom: 0,
                    child: ColoredBox(color: colors.borderSubtle),
                  ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: wireY,
                  height: 2,
                  child: ColoredBox(color: colors.textMuted),
                ),
                Positioned(
                  left: 0,
                  top: wireY - 1,
                  height: 4,
                  width: kakuSize / 2 + span * progress,
                  child: ColoredBox(color: colors.signal),
                ),
                Positioned(
                  left: span * progress,
                  top: 0,
                  child: Kaku(pose: pose, size: kakuSize),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
