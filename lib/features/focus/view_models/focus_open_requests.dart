import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A request to show the focus view for a session.
typedef FocusOpenRequest = ({int sessionId, int serial});

/// Asks the shell to open a session's focus view: from a notification tap
/// or a pending celebration. Repeated requests for the same session within
/// a few seconds are dropped, so two sources never open it twice.
class FocusOpenRequests extends Notifier<FocusOpenRequest?> {
  var _serial = 0;
  DateTime? _lastAt;

  static const Duration _dedupe = Duration(seconds: 3);

  @override
  FocusOpenRequest? build() => null;

  // The last request is remembered after it is consumed, for the dedupe.
  FocusOpenRequest? _last;

  void request(int sessionId) {
    final now = DateTime.now();
    final last = _last;
    final lastAt = _lastAt;
    if (last != null &&
        last.sessionId == sessionId &&
        lastAt != null &&
        now.difference(lastAt) < _dedupe) {
      return;
    }
    _lastAt = now;
    state = _last = (sessionId: sessionId, serial: ++_serial);
  }

  /// Called once the request was handled.
  void consume(int serial) {
    if (state?.serial == serial) state = null;
  }
}

final focusOpenRequestsProvider =
    NotifierProvider<FocusOpenRequests, FocusOpenRequest?>(
      FocusOpenRequests.new,
    );
