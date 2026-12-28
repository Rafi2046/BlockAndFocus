import 'dart:math' as math;

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme/theme_context.dart';

/// Circular progress from 0 to 1. Animates between values unless the system
/// asks to reduce motion. Screen readers hear the localized percentage.
class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.value,
    this.size = 160,
    this.strokeWidth = 12,
    this.color,
    this.child,
  });

  /// Clamped to 0–1.
  final double value;
  final double size;
  final double strokeWidth;

  /// Defaults to the primary color.
  final Color? color;

  /// Shown in the middle, e.g. remaining time.
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final target = value.clamp(0.0, 1.0);
    final colors = context.colors;
    final motion = context.motion;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final percent = NumberFormat.percentPattern(locale).format(target);

    return Semantics(
      label: context.l10n.progressLabel(percent),
      excludeSemantics: child == null,
      child: SizedBox.square(
        dimension: size,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: target),
          duration: motion.resolve(context, motion.long),
          curve: motion.standardCurve,
          builder: (context, animated, _) => CustomPaint(
            painter: ProgressRingPainter(
              progress: animated,
              color: color ?? colors.primary,
              trackColor: colors.surfaceMuted,
              strokeWidth: strokeWidth,
            ),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}

/// Paints the track and the arc, starting at 12 o'clock.
class ProgressRingPainter extends CustomPainter {
  const ProgressRingPainter({
    required this.progress,
    required this.color,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color color;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(strokeWidth / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 2 * math.pi, false, paint..color = trackColor);
    if (progress <= 0) return;
    final sweep = 2 * math.pi * progress;
    canvas.drawArc(rect, -math.pi / 2, sweep, false, paint..color = color);
  }

  @override
  bool shouldRepaint(ProgressRingPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.color != color ||
      oldDelegate.trackColor != trackColor ||
      oldDelegate.strokeWidth != strokeWidth;
}
