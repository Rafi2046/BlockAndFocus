import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/app.dart';
import 'package:goal_app/core/database/app_database.dart';
import 'package:goal_app/core/error/failure.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/settings/locale_controller.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/fake_clock.dart';
import '../../helpers/pump_app.dart';

class _BrokenRepository extends GoalRepository {
  _BrokenRepository(super.db, super.clock);

  int attempts = 0;

  @override
  Future<Result<void>> syncHistory() async {
    attempts++;
    return const Err(StorageFailure());
  }
}

void main() {
  final clock = FakeClock(DateTime(2026, 12, 28, 10));

  Future<ProviderContainer> pumpToday(
    WidgetTester tester, {
    String locale = 'en',
    List<GoalDraft> goals = const [],
  }) async {
    final container = await createTestContainer(
      overrides: [clockProvider.overrideWithValue(clock)],
    );
    await container
        .read(localeControllerProvider.notifier)
        .select(Locale(locale));
    for (final draft in goals) {
      await container.read(goalRepositoryProvider).create(draft);
    }
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    await tester.pumpAndSettle();
    return container;
  }

  testWidgets('no goals shows the empty state with an add action', (
    tester,
  ) async {
    await pumpToday(tester);
    expect(find.text('Nothing here? Then who do I nag?'), findsOneWidget);
    expect(find.text('Add goal'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsNothing);
  });

  testWidgets('mark as done, then undo the same day', (tester) async {
    await pumpToday(
      tester,
      goals: [GoalDraft.blank.copyWith(title: 'Read a book')],
    );
    expect(find.text('Monday, December 28'), findsOneWidget);
    expect(find.text('0 of 1 done'), findsOneWidget);
    expect(find.text('Read a book'), findsOneWidget);

    await tester.tap(find.text('I did it'));
    await tester.pumpAndSettle();
    expect(find.text('1 of 1 done'), findsOneWidget);
    expect(find.text('All done for today'), findsOneWidget);
    // Undo twice over: in the snack bar, and on the done goal all day.
    expect(find.text('Read a book: done.'), findsOneWidget);
    final snackUndo = find.descendant(
      of: find.byType(SnackBar),
      matching: find.text('Undo'),
    );
    expect(snackUndo, findsOneWidget);
    expect(find.text('Undo'), findsNWidgets(2));

    await tester.tap(snackUndo);
    await tester.pumpAndSettle();
    expect(find.text('0 of 1 done'), findsOneWidget);
    expect(find.text('I did it'), findsOneWidget);
  });

  testWidgets('renders the date and summary in Bangla', (tester) async {
    await pumpToday(
      tester,
      locale: 'bn',
      goals: [GoalDraft.blank.copyWith(title: 'বই পড়া')],
    );
    expect(find.textContaining('২৮'), findsOneWidget);
    expect(find.text('১টার মধ্যে ০টা হলো'), findsOneWidget);
    expect(find.text('২০ মিনিট'), findsOneWidget);
  });

  testWidgets('Bangla at 200% text does not overflow', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await pumpToday(
      tester,
      locale: 'bn',
      goals: [
        GoalDraft.blank.copyWith(
          title: 'ক্ষ্ম স্ত্র উজ্জ্বল স্বপ্ন কৃতজ্ঞ ' * 2,
        ),
        GoalDraft.blank.copyWith(title: 'বই পড়া'),
      ],
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('করে ফেলেছি').first);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('a sync failure shows the error state and retries', (
    tester,
  ) async {
    late _BrokenRepository broken;
    final container = await createTestContainer(
      overrides: [
        clockProvider.overrideWithValue(clock),
        goalRepositoryProvider.overrideWith((ref) {
          return broken = _BrokenRepository(
            ref.watch(appDatabaseProvider),
            clock,
          );
        }),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    await tester.pumpAndSettle();
    expect(find.text('Something went wrong'), findsOneWidget);
    final before = broken.attempts;
    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(broken.attempts, before + 1);
  });
}
