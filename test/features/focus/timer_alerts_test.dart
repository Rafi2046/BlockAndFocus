import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/notifications/notification_providers.dart';
import 'package:goal_app/core/settings/locale_controller.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/features/focus/data/focus_session_repository.dart';
import 'package:goal_app/features/focus/domain/focus_session.dart';
import 'package:goal_app/features/focus/view_models/session_supervisor.dart';
import 'package:goal_app/features/focus/view_models/timer_alerts.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_clock.dart';
import '../../helpers/fake_notification_service.dart';
import '../../helpers/pump_app.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late FakeClock clock;
  late FakeNotificationService notifications;
  late ProviderContainer container;
  late FocusSessionRepository sessions;

  const id = NotificationIds.focusTimer;

  setUp(() async {
    clock = FakeClock(DateTime(2026, 12, 28, 9));
    notifications = FakeNotificationService(enabled: true);
    container = await createTestContainer(
      notifications: notifications,
      overrides: [clockProvider.overrideWithValue(clock)],
    );
    container.listen(timerAlertsProvider, (_, _) {});
    sessions = container.read(focusSessionRepositoryProvider);
  });

  /// Lets the supervisor's stream and the alert queue catch up.
  Future<void> settle() async {
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(Duration.zero);
    }
    await pumpEventQueue();
  }

  Future<FocusSession> startRead({int minutes = 20}) async {
    final goal =
        (await container
                    .read(goalRepositoryProvider)
                    .create(
                      GoalDraft.blank.copyWith(
                        title: 'Read',
                        targetMinutes: () => minutes,
                      ),
                    )
                as Ok<int>)
            .value;
    final session = (await sessions.start(goal) as Ok<FocusSession>).value;
    await settle();
    return session;
  }

  test('schedules the alert for when the target is reached', () async {
    final session = await startRead();
    final (at, content) = notifications.scheduled[id]!;
    expect(at, clock.now().toUtc().add(const Duration(minutes: 20)));
    expect(content.title, 'Focus complete: Read');
    expect(content.channel.name, 'Focus timer');
    expect(sessionIdFromPayload(content.payload), session.id);
  });

  test('pause cancels it; resume schedules the remaining time', () async {
    final session = await startRead();
    clock.advance(const Duration(minutes: 5));
    await sessions.pause(session.id);
    await settle();
    expect(notifications.scheduled, isEmpty);

    clock.advance(const Duration(hours: 1));
    await sessions.resume(session.id);
    await settle();
    expect(
      notifications.scheduled[id]!.$1,
      clock.now().toUtc().add(const Duration(minutes: 15)),
    );
  });

  test('ending or completing cancels it', () async {
    final session = await startRead();
    await sessions.end(session.id);
    await settle();
    expect(notifications.scheduled, isEmpty);

    clock.advance(const Duration(minutes: 1));
    final again = await sessions.start(session.goalId);
    await settle();
    expect(notifications.scheduled, isNotEmpty);
    clock.advance(const Duration(minutes: 30));
    await sessions.complete((again as Ok<FocusSession>).value.id);
    await settle();
    expect(notifications.scheduled, isEmpty);
  });

  test('a clock fix moves the alert', () async {
    final session = await startRead();
    final start = clock.now().toUtc();
    // The wall clock jumped 3 minutes ahead while no time passed.
    clock.advance(const Duration(minutes: 3));
    await sessions.rebase(session.id, const Duration(minutes: 3));
    await settle();
    expect(
      notifications.scheduled[id]!.$1,
      start.add(const Duration(minutes: 23)),
    );
  });

  test('changing the language reschedules it in that language', () async {
    await startRead();
    final before = notifications.history.length;
    await container
        .read(localeControllerProvider.notifier)
        .select(const Locale('bn'));
    await settle();
    expect(notifications.history.length, before + 1);
    final content = notifications.scheduled[id]!.$2;
    expect(content.title, 'ফোকাস সম্পন্ন: Read');
    expect(content.channel.name, 'ফোকাস টাইমার');
  });

  test('payloads round-trip and other payloads are ignored', () {
    expect(sessionIdFromPayload(focusPayload(42)), 42);
    expect(sessionIdFromPayload(null), isNull);
    expect(sessionIdFromPayload('reminder:3'), isNull);
    expect(container.read(sessionSupervisorProvider), isNull);
  });
}
