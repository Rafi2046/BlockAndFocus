import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../theme/app_motion.dart';
import '../../theme/theme_context.dart';
import 'kaku_painter.dart';

export 'kaku_painter.dart' show KakuPose;

/// Kaku the crow. Decorative: hidden from screen readers, so whatever Kaku
/// "says" must be real text next to it ([KakuSays]).
///
/// Kaku bobs once when it appears or changes pose, and pecks when tapped.
/// Every animation is finite (screens settle) and none plays with reduce
/// motion on.
class Kaku extends StatefulWidget {
  const Kaku({super.key, this.pose = KakuPose.watching, this.size = 88});

  final KakuPose pose;

  /// Width; the height follows Kaku's proportions.
  final double size;

  @override
  State<Kaku> createState() => _KakuState();
}

class _KakuState extends State<Kaku> with SingleTickerProviderStateMixin {
  late final AnimationController _bob = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
  );
  bool _greeted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_greeted) return;
    _greeted = true;
    _play();
  }

  @override
  void didUpdateWidget(Kaku old) {
    super.didUpdateWidget(old);
    if (old.pose != widget.pose) _play();
  }

  void _play() {
    if (AppMotion.reduceMotion(context)) return;
    _bob.forward(from: 0);
  }

  @override
  void dispose() {
    _bob.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final light = Theme.of(context).brightness == Brightness.light;
    final inks = KakuInks(
      body: colors.crow,
      shade: colors.crowShade,
      edge: colors.crowEdge,
      beak: colors.signal,
      // The eye is always the lightest tone, on a soot or charcoal head.
      eye: light ? colors.surface : colors.textPrimary,
      pupil: colors.onSignal,
      legs: colors.textMuted,
    );
    final height = widget.size * KakuPainter.box.height / KakuPainter.box.width;
    final hop = widget.pose == KakuPose.proud;
    return ExcludeSemantics(
      child: GestureDetector(
        onTap: _play,
        child: AnimatedBuilder(
          animation: _bob,
          builder: (context, child) {
            final t = Curves.easeOut.transform(_bob.value);
            final lift = math.sin(math.pi * t) * height * (hop ? 0.14 : 0.05);
            // A peck: tip forward (to the left) and back, around the feet.
            final tip = math.sin(2 * math.pi * t) * (hop ? 0 : 0.07);
            return Transform.translate(
              offset: Offset(0, -lift),
              child: Transform.rotate(
                angle: -tip,
                alignment: Alignment.bottomCenter,
                child: child,
              ),
            );
          },
          child: CustomPaint(
            size: Size(widget.size, height),
            painter: KakuPainter(pose: widget.pose, inks: inks),
          ),
        ),
      ),
    );
  }
}
