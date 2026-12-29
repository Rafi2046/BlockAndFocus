import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/app.dart';
import 'package:goal_app/core/settings/locale_controller.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/fake_clock.dart';
import '../../../helpers/pump_app.dart';

void main() {
  Future<ProviderContainer> openEditor(
    WidgetTester tester, {
    String locale = 'en',
  }) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final container = await createTestContainer(
      overrides: [
        clockProvider.overrideWithValue(FakeClock(DateTime(2026, 12, 28, 9))),
      ],
    );
    await container
        .read(localeControllerProvider.notifier)
        .select(Locale(locale));
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    await tester.pumpAndSettle();
    // At large text sizes the empty state scrolls; bring its button in.
    await tester.ensureVisible(find.byType(AppAddGoalFinder.button));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(AppAddGoalFinder.button));
    await tester.pumpAndSettle();
    return container;
  }

  testWidgets('Save stays enabled and shows inline errors when tapped', (
    tester,
  ) async {
    await openEditor(tester);
    expect(find.text('New goal'), findsOneWidget);
    expect(find.text('Give your goal a name.'), findsNothing);

    // Deselect every day so two fields are invalid.
    for (final day in [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ]) {
      await tester.ensureVisible(find.bySemanticsLabel(day));
      await tester.tap(find.bySemanticsLabel(day));
    }
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Give your goal a name.'), findsOneWidget);
    expect(find.text('Pick at least one day.'), findsOneWidget);
    // Scrolled back up to the first invalid field.
    expect(tester.getTopLeft(find.byType(TextField)).dy, lessThan(1000 / 3));
  });

  testWidgets('a valid goal saves and appears on Today', (tester) async {
    final container = await openEditor(tester);
    await tester.enterText(find.byType(TextField), 'Walk the dog');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('New goal'), findsNothing);
    expect(find.text('Walk the dog'), findsOneWidget);
    // Drift streams need real async time, not the test's fake clock.
    final goals = await tester.runAsync(
      () => container.read(goalRepositoryProvider).watchActive().first,
    );
    expect(goals!.single.title, 'Walk the dog');
  });

  testWidgets('leaving with unsaved changes asks first', (tester) async {
    await openEditor(tester);
    await tester.tap(find.text('Read'));
    await tester.pumpAndSettle();

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Discard changes?'), findsOneWidget);
    await tester.tap(find.text('Keep editing'));
    await tester.pumpAndSettle();
    expect(find.text('New goal'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.text('New goal'), findsNothing);
    expect(find.text('Nothing here? Then who do I nag?'), findsOneWidget);
  });

  testWidgets('Bangla editor at 200% text does not overflow', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await openEditor(tester, locale: 'bn');
    await tester.tap(find.text('সেভ করো'));
    await tester.pumpAndSettle();
    expect(find.text('কাজটার একটা নাম দাও।'), findsOneWidget);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -3000));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}

/// The empty state's "Add goal" button opens the editor.
abstract final class AppAddGoalFinder {
  static const Type button = FilledButton;
}
