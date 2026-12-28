import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/features/focus/domain/focus_session.dart';
import 'package:goal_app/features/focus/domain/foreground_anchor.dart';

import '../../helpers/session_fixtures.dart';

void main() {
  group('elapsed time', () {
    test('running adds the current stretch to banked time', () {
      final s = testSession(accumulated: 100);
      expect(s.elapsedAt(t0.add(const Duration(seconds: 50))), 150);
      expect(s.remainingAt(t0.add(const Duration(seconds: 50))), 1050);
    });

    test('paused time does not grow', () {
      final s = testSession(accumulated: 100, state: SessionState.paused);
      expect(s.elapsedAt(t0.add(const Duration(days: 3))), 100);
    });

    test('never above planned', () {
      final s = testSession(accumulated: 1000);
      expect(s.elapsedAt(t0.add(const Duration(hours: 5))), 1200);
      expect(s.remainingAt(t0.add(const Duration(hours: 5))), 0);
    });

    test('never negative when the saved instant is in the future', () {
      final s = testSession(accumulated: 100);
      final earlier = t0.subtract(const Duration(days: 30));
      expect(s.elapsedAt(earlier), 100);
      expect(s.hasFutureTimestampAt(earlier), isTrue);
      expect(s.hasFutureTimestampAt(t0), isFalse);
    });

    test('a future pause instant is detected too', () {
      final s = testSession(state: SessionState.paused);
      expect(
        s.hasFutureTimestampAt(t0.subtract(const Duration(hours: 1))),
        isTrue,
      );
    });
  });

  group('completion instant', () {
    test('is when the remaining time runs out, by saved instants', () {
      final s = testSession(accumulated: 200);
      expect(s.completesAt, t0.add(const Duration(seconds: 1000)));
      expect(s.isDueAt(t0.add(const Duration(seconds: 999))), isFalse);
      expect(s.isDueAt(t0.add(const Duration(seconds: 1000))), isTrue);
    });

    test('a paused session has none', () {
      final s = testSession(state: SessionState.paused);
      expect(s.completesAt, isNull);
      expect(s.isDueAt(t0.add(const Duration(days: 1))), isFalse);
    });
  });

  group('foreground anchor', () {
    const anchorMono = Duration(minutes: 5);
    final anchor = ForegroundAnchor(t0, anchorMono);

    test('no jump when wall and real time agree, within tolerance', () {
      expect(
        anchor.wallJump(
          t0.add(const Duration(seconds: 61)),
          anchorMono + const Duration(seconds: 60),
        ),
        Duration.zero,
      );
    });

    test('detects the wall clock moving forward or back', () {
      final mono = anchorMono + const Duration(seconds: 10);
      expect(
        anchor.wallJump(t0.add(const Duration(hours: 1, seconds: 10)), mono),
        const Duration(hours: 1),
      );
      expect(
        anchor.wallJump(
          t0
              .subtract(const Duration(days: 30))
              .add(const Duration(seconds: 10)),
          mono,
        ),
        -const Duration(days: 30),
      );
    });
  });
}
