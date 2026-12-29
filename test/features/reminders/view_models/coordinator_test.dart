import 'dart:ui' show Locale;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/settings/locale_controller.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/features/focus/data/focus_session_repository.dart';
import 'package:goal_app/features/goals/data/daily_log_repository.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:goal_app/features/reminders/view_models/reminder_coordinator.dart';
import 'package:goal_app/features/reminders/view_models/reminder_providers.dart';

import '../../../helpers/fake_clock.dart';
import '../../../helpers/fake_notification_service.dart';
import '../../../helpers/pump_app.dart';
import '../engine_harness.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ProviderContainer container;
  late FakeNotificationService plugin;
  final clock = FakeClock(DateTime(2026, 12, 29, 8));

  Future<void> settle() =>
      Future<void>.delayed(ReminderCoordinator.debounce * 3);

  List<int?> todaysLeads() =>
      scheduledReminders(plugin)
          .where((r) => r.$1.toLocal().day == 29)
          .map((r) => r.$2)
          .toList();

  setUp(() async {
    clock.set(DateTime(2026, 12, 29, 8));
    plugin = FakeNotificationService(enabled: true);
    container = await createTestContainer(
      notifications: plugin,
      planReminders: true,
      overrides: [clockProvider.overrideWithValue(clock)],
    );
    container.listen(reminderCoordinatorProvider, (_, _) {});
  });

  Future<int> create(String title) async {
    final result = await container
        .read(goalRepositoryProvider)
        .create(GoalDraft.blank.copyWith(title: title));
    return (result as Ok<int>).value;
  }

  test('every change to goals and logs reaches the schedule', () async {
    final read = await create('Read');
    final walk = await create('Walk');
    await settle();
    expect(container.read(reminderCoordinatorProvider)?.converged, isTrue);
    expect(todaysLeads(), contains(read));

    final logs = container.read(dailyLogRepositoryProvider);
    await logs.markDone(read);
    await settle();
    expect(todaysLeads(), isNot(contains(read)));
    expect(todaysLeads(), contains(walk));

    await logs.undo(read);
    await settle();
    expect(todaysLeads(), contains(read));

    final goals = container.read(goalRepositoryProvider);
    await goals.archive(walk);
    await settle();
    expect(scheduledReminders(plugin).map((r) => r.$2), isNot(contains(walk)));
    expect(
      plugin.scheduled.values.every((e) => !e.$2.body.contains('Walk')),
      isTrue,
    );
    await goals.restore(walk);
    await settle();
    expect(
      plugin.scheduled.values.any((e) => e.$2.body.contains('Walk')),
      isTrue,
    );
  });

  test('a running session silences reminders until it completes', () async {
    final read = await create('Read');
    clock.set(DateTime(2026, 12, 29, 10));
    await settle();
    await container.read(focusSessionRepositoryProvider).start(read);
    await settle();
    final first = scheduledReminders(plugin).first.$1.toLocal();
    expect(first.isAfter(DateTime(2026, 12, 29, 10, 20)), isTrue);
  });

  test('a language change re-renders every reminder', () async {
    await create('Read');
    await settle();
    expect(plugin.scheduled.values.first.$2.title, startsWith('Caw!'));
    await container
        .read(localeControllerProvider.notifier)
        .select(const Locale('bn'));
    await settle();
    final content = plugin.scheduled.values.first.$2;
    expect(content.title, startsWith('কা!'));
    expect(content.channel.name, 'কাকুর তাগাদা');
    expect(
      (await container.read(reminderStoreProvider).state()).localeTag,
      'bn',
    );
  });
}
