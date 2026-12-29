import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_motion.dart';
import '../../../core/theme/theme_context.dart';

/// The app's own completion moment: Kaku (the [ring] slot) swells once while
/// yellow sparks rise and fade around it, with a firm haptic tap. With reduce
/// motion on, only the haptic plays and Kaku stays still.
class CompletionCelebration extends StatefulWidget {
  const CompletionCelebration({
    super.key,
    required this.ring,
    required this.ringSize,
    required this.play,
    this.onPlayed,
  });

  final Widget ring;
  final double ringSize;

  /// False when this session was already celebrated: show it still.
  final bool play;
  final VoidCallback? onPlayed;

  @override
  State<CompletionCelebration> createState() => _CompletionCelebrationState();
}

class _CompletionCelebrationState extends State<CompletionCelebration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started || !widget.play) return;
    _started = true;
    HapticFeedback.mediumImpact();
    if (!AppMotion.reduceMotion(context)) _controller.forward();
    widget.onPlayed?.call();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final canvas = widget.ringSize * 1.6;
    final swell = TweenSequence([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.08), weight: 30),
      TweenSequenceItem(tween: Tween(begin: 1.08, end: 1.0), weight: 70),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    return SizedBox.square(
      dimension: canvas,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: _SparksPainter(
                  progress: _controller,
                  innerRadius: widget.ringSize / 2,
                  colors: [colors.streak, colors.primary, colors.success],
                ),
              ),
            ),
          ),
          ScaleTransition(scale: swell, child: widget.ring),
        ],
      ),
    );
  }
}

/// Small sharp sparks that leave the ring's edge and fade outward.
class _SparksPainter extends CustomPainter {
  _SparksPainter({
    required this.progress,
    required this.innerRadius,
    required this.colors,
  }) : super(repaint: progress);

  final Animation<double> progress;
  final double innerRadius;
  final List<Color> colors;

  static const int _count = 14;

  @override
  void paint(Canvas canvas, Size size) {
    final t = progress.value;
    if (t == 0 || t == 1) return;
    final center = size.center(Offset.zero);
    final travel = Curves.easeOutCubic.transform(t);
    final fade = 1 - Curves.easeIn.transform(t);
    for (var i = 0; i < _count; i++) {
      // Uneven angles and distances so it feels hand-made, not mechanical.
      final angle = (i / _count) * 2 * math.pi + (i.isEven ? 0.12 : -0.08);
      final reach = innerRadius * (0.25 + 0.2 * ((i * 7) % 5) / 4);
      final radius = innerRadius + 6 + reach * travel;
      final offset = center + Offset(math.cos(angle), math.sin(angle)) * radius;
      final paint = Paint()
        ..color = colors[i % colors.length].withValues(alpha: fade);
      final side = (i % 3 == 0 ? 7.0 : 5.0) * (1 - 0.4 * travel);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: offset, width: side, height: side),
          Radius.circular(side / 8),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_SparksPainter old) =>
      old.innerRadius != innerRadius || old.colors != colors;
}
