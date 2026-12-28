import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/app.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/features/focus/data/focus_session_repository.dart';
import 'package:goal_app/features/focus/domain/focus_session.dart';
import 'package:goal_app/features/focus/view_models/celebration_controller.dart';
import 'package:goal_app/features/focus/widgets/completion_celebration.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_clock.dart';
import '../../helpers/pump_app.dart';

void main() {
  late FakeClock clock;
  late List<String> haptics;

  setUp(() {
    clock = FakeClock(DateTime(2026, 12, 28, 9));
    haptics = [];
  });

  /// A goal whose 1-minute session completed while the app was closed.
  Future<ProviderContainer> completedWhileAway(
    WidgetTester tester, {
    bool deleteGoal = false,
    bool reduceMotion = false,
  }) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'HapticFeedback.vibrate') {
          haptics.add('${call.arguments}');
        }
        return null;
      },
    );
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        FakeAccessibilityFeatures(disableAnimations: reduceMotion);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final container = await createTestContainer(
      overrides: [clockProvider.overrideWithValue(clock)],
    );
    final goals = container.read(goalRepositoryProvider);
    final sessions = container.read(focusSessionRepositoryProvider);
    final goalId = (await goals.create(
      GoalDraft.blank.copyWith(title: 'Read', targetMinutes: () => 1),
    ) as Ok<int>).value;
    final session = (await sessions.start(goalId) as Ok<FocusSession>).value;
    clock.advance(const Duration(minutes: 5));
    await sessions.complete(session.id);
    if (deleteGoal) await goals.delete(goalId);
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 250));
    }
    return container;
  }

  testWidgets('opens and celebrates once with a haptic', (tester) async {
    final container = await completedWhileAway(tester);
    expect(find.text('Goal reached!'), findsOneWidget);
    final celebration = tester.widget<CompletionCelebration>(
      find.byType(CompletionCelebration),
    );
    expect(celebration.play, isTrue);
    expect(haptics, ['HapticFeedbackType.mediumImpact']);

    final controller = container.read(celebrationControllerProvider.notifier);
    expect(controller.isCelebrated(1), isTrue);
    await controller.check();
    expect(container.read(celebrationControllerProvider), isNull);
    await finishApp(tester, container);
  });

  testWidgets('reduce motion keeps the ring still', (tester) async {
    final container = await completedWhileAway(tester, reduceMotion: true);
    expect(find.text('Goal reached!'), findsOneWidget);
    final scale = tester.widget<ScaleTransition>(
      find.descendant(
        of: find.byType(CompletionCelebration),
        matching: find.byType(ScaleTransition),
      ),
    );
    expect(scale.scale.value, 1);
    expect(haptics, hasLength(1));
    await finishApp(tester, container);
  });

  testWidgets('a deleted goal is not celebrated', (tester) async {
    final container = await completedWhileAway(tester, deleteGoal: true);
    expect(find.text('Goal reached!'), findsNothing);
    expect(haptics, isEmpty);
    await finishApp(tester, container);
  });
}
