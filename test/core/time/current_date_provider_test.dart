import 'package:fake_async/fake_async.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/core/time/current_date_provider.dart';
import 'package:goal_app/core/time/local_date.dart';

/// Wall time that advances with fake async time, plus manual jumps.
class _AsyncClock implements Clock {
  _AsyncClock(this._async, this._start);

  final FakeAsync _async;
  final DateTime _start;
  Duration jump = Duration.zero;

  @override
  DateTime now() => _start.add(_async.elapsed + jump);
}

/// Walks the real lifecycle sequence: AppLifecycleListener rejects jumps.
void _backgroundAndResume() {
  const states = [
    AppLifecycleState.inactive,
    AppLifecycleState.hidden,
    AppLifecycleState.paused,
    AppLifecycleState.hidden,
    AppLifecycleState.inactive,
    AppLifecycleState.resumed,
  ];
  for (final state in states) {
    WidgetsBinding.instance.handleAppLifecycleStateChanged(state);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  void run(
    DateTime start,
    void Function(FakeAsync, _AsyncClock, ProviderContainer) body,
  ) {
    fakeAsync((async) {
      final clock = _AsyncClock(async, start);
      final container = ProviderContainer(
        overrides: [clockProvider.overrideWithValue(clock)],
      );
      body(async, clock, container);
      container.dispose();
    });
  }

  test('changes date just after local midnight', () {
    run(DateTime(2026, 12, 28, 23, 59, 30), (async, clock, container) {
      final dates = <LocalDate>[];
      container.listen(currentDateProvider, (_, next) => dates.add(next));
      expect(container.read(currentDateProvider), LocalDate(2026, 12, 28));

      async.elapse(const Duration(seconds: 29));
      expect(dates, isEmpty);
      async.elapse(const Duration(seconds: 2));
      expect(dates, [LocalDate(2026, 12, 29)]);

      async.elapse(const Duration(days: 1));
      expect(dates, [LocalDate(2026, 12, 29), LocalDate(2026, 12, 30)]);
    });
  });

  test('catches up on resume after the clock jumps', () {
    run(DateTime(2026, 12, 28, 10), (async, clock, container) {
      final dates = <LocalDate>[];
      container.listen(currentDateProvider, (_, next) => dates.add(next));
      container.read(currentDateProvider);

      clock.jump = const Duration(days: 3);
      _backgroundAndResume();
      expect(dates, [LocalDate(2026, 12, 31)]);

      clock.jump = const Duration(days: -1);
      _backgroundAndResume();
      expect(dates.last, LocalDate(2026, 12, 27));
    });
  });

  test('does not notify when resuming on the same date', () {
    run(DateTime(2026, 12, 28, 10), (async, clock, container) {
      var notified = 0;
      container.listen(currentDateProvider, (_, _) => notified++);
      container.read(currentDateProvider);
      _backgroundAndResume();
      async.elapse(const Duration(hours: 1));
      expect(notified, 0);
    });
  });
}
