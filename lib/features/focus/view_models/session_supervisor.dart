import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/time/clock.dart';
import '../../../core/time/monotonic_clock.dart';
import '../data/focus_session_repository.dart';
import '../domain/focus_session.dart';
import '../domain/foreground_anchor.dart';

/// Keeps the active session honest while the app runs. State is the active
/// session (null when none).
///
/// - Foreground: every second, compares the wall clock with a monotonic
///   clock anchored in this foreground stretch. A jump means the user
///   changed the clock; the saved instant is shifted so elapsed time stays
///   true. It also completes the session when its time is up.
/// - Background: saves a wall-clock checkpoint and discards the anchor; the
///   monotonic clock may stop in deep sleep, so it is never compared across
///   background time.
/// - Foreground again: recovery recalculates from saved UTC instants, then
///   a new anchor starts.
class SessionSupervisor extends Notifier<FocusSession?> {
  Timer? _ticker;
  ForegroundAnchor? _anchor;
  bool _foreground = true;
  bool _busy = false;

  FocusSessionRepository get _repo => ref.read(focusSessionRepositoryProvider);

  @override
  FocusSession? build() {
    final repo = ref.watch(focusSessionRepositoryProvider);
    final sub = repo.watchActive().listen(_onSession);
    final lifecycle = AppLifecycleListener(
      onHide: () => unawaited(onBackground()),
      onShow: () => unawaited(onForeground()),
    );
    ref.onDispose(() {
      sub.cancel();
      lifecycle.dispose();
      _ticker?.cancel();
    });
    return null;
  }

  void _onSession(FocusSession? session) {
    state = session;
    _syncTicker();
  }

  void _syncTicker() {
    final running = state?.isRunning ?? false;
    if (running && _foreground) {
      _anchor ??= _readAnchor();
      _ticker ??= Timer.periodic(ref.read(sessionCheckIntervalProvider), (_) {
        tick();
      });
    } else {
      _ticker?.cancel();
      _ticker = null;
    }
  }

  ForegroundAnchor _readAnchor() => ForegroundAnchor(
    ref.read(clockProvider).now().toUtc(),
    ref.read(monotonicClockProvider).elapsed,
  );

  /// Pauses a running session or resumes a paused one.
  Future<void> togglePause() async {
    final session = state;
    if (session == null) return;
    await (session.isPaused
        ? _repo.resume(session.id)
        : _repo.pause(session.id));
  }

  /// One foreground check. Public for tests.
  Future<void> tick() async {
    final session = state;
    if (_busy || !_foreground || session == null || !session.isRunning) return;
    _busy = true;
    try {
      final reading = _readAnchor();
      final jump = _anchor?.wallJump(reading.wall, reading.monotonic);
      _anchor = reading;
      if (jump != null && jump != Duration.zero) {
        await _repo.rebase(session.id, jump);
        return;
      }
      if (session.isDueAt(reading.wall)) await _repo.complete(session.id);
    } finally {
      _busy = false;
    }
  }

  /// The app left the foreground. Public for tests.
  Future<void> onBackground() async {
    _foreground = false;
    _anchor = null;
    _syncTicker();
    final session = state;
    if (session != null && session.isRunning) {
      await _repo.checkpoint(session.id);
    }
  }

  /// The app is visible again. Public for tests.
  Future<void> onForeground() async {
    _foreground = true;
    await _repo.recover();
    _anchor = _readAnchor();
    _syncTicker();
  }
}

/// How often the supervisor checks the clock in the foreground.
final sessionCheckIntervalProvider = Provider<Duration>(
  (ref) => const Duration(seconds: 1),
);

final sessionSupervisorProvider =
    NotifierProvider<SessionSupervisor, FocusSession?>(SessionSupervisor.new);

/// The current time, once a second, for widgets that show a running timer.
/// Time itself always comes from the saved session; this only redraws.
final focusTickProvider = StreamProvider.autoDispose<DateTime>((ref) {
  final clock = ref.watch(clockProvider);
  return Stream<DateTime>.periodic(
    const Duration(seconds: 1),
    (_) => clock.now().toUtc(),
  );
});
