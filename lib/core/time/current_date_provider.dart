import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'clock.dart';
import 'local_date.dart';

/// Today's date for the user. Changes at local midnight and is re-checked
/// whenever the app resumes, so a phone that slept through midnight, or whose
/// clock or time zone changed, catches up. Notifies only on a real change.
class CurrentDateController extends Notifier<LocalDate> {
  Timer? _timer;

  Clock get _clock => ref.read(clockProvider);

  @override
  LocalDate build() {
    ref.watch(clockProvider);
    final listener = AppLifecycleListener(onResume: refresh);
    ref.onDispose(() {
      _timer?.cancel();
      listener.dispose();
    });
    final today = LocalDate.today(_clock);
    _scheduleNextCheck(today);
    return today;
  }

  /// Re-reads the clock; also reschedules the midnight timer.
  void refresh() {
    final today = LocalDate.today(_clock);
    if (today != state) state = today;
    _scheduleNextCheck(today);
  }

  void _scheduleNextCheck(LocalDate today) {
    _timer?.cancel();
    final next = today.addDays(1);
    final midnight = DateTime(next.year, next.month, next.day);
    var delay = midnight.difference(_clock.now());
    // Fire just after midnight; never spin if the clock is already past it.
    delay = delay.isNegative ? const Duration(seconds: 1) : delay;
    _timer = Timer(delay + const Duration(milliseconds: 500), refresh);
  }
}

final currentDateProvider = NotifierProvider<CurrentDateController, LocalDate>(
  CurrentDateController.new,
);
