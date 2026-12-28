import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/database/app_database.dart';
import 'package:goal_app/core/error/error_reporter.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/time/clock.dart';
import 'package:goal_app/features/goals/data/goal_repository.dart';
import 'package:goal_app/features/goals/domain/goal_color.dart';
import 'package:goal_app/features/goals/domain/goal_draft.dart';
import 'package:goal_app/features/goals/domain/goal_preset.dart';
import 'package:goal_app/features/goals/domain/weekday_set.dart';
import 'package:goal_app/features/goals/view_models/goal_editor_state.dart';
import 'package:goal_app/features/goals/view_models/goal_editor_view_model.dart';

import '../../../helpers/fake_clock.dart';

void main() {
  late ProviderContainer container;

  setUp(() {
    container = ProviderContainer(
      retry: noAutomaticRetry,
      overrides: [
        clockProvider.overrideWithValue(FakeClock(DateTime(2026, 12, 28, 9))),
        appDatabaseProvider.overrideWith((ref) {
          final db = AppDatabase(NativeDatabase.memory());
          ref.onDispose(db.close);
          return db;
        }),
      ],
    );
  });
  tearDown(() => container.dispose());

  Future<GoalEditorViewModel> open([int? id]) async {
    final provider = goalEditorViewModelProvider(id);
    container.listen(provider, (_, _) {});
    await container.read(provider.future);
    return container.read(provider.notifier);
  }

  GoalEditorState form([int? id]) =>
      container.read(goalEditorViewModelProvider(id)).requireValue;

  test('a new goal starts blank, clean and without errors', () async {
    await open();
    expect(form().draft, GoalDraft.blank);
    expect(form().isDirty, isFalse);
    expect(form().visibleErrors, isEmpty);
  });

  test('saving an invalid form reveals errors and names the first', () async {
    final vm = await open();
    vm.toggleDay(1);
    vm.useCustomMinutes();
    vm.setCustomMinutes('0');
    final outcome = await vm.save();
    expect((outcome as Invalid).firstInvalid, GoalField.title);
    expect(form().visibleErrors.keys, [GoalField.title, GoalField.minutes]);
    expect(form().isSaving, isFalse);
  });

  test('custom minutes accept only whole numbers', () async {
    final vm = await open();
    vm.useCustomMinutes();
    vm.setCustomMinutes(' 90 ');
    expect(form().draft.targetMinutes, 90);
    vm.setCustomMinutes('abc');
    expect(form().draft.targetMinutes, isNull);
    vm.selectQuickMinutes(15);
    expect(form().customMinutes, isFalse);
    expect(form().draft.targetMinutes, 15);
  });

  test('a preset fills every field with the given title', () async {
    final vm = await open();
    vm.applyPreset(GoalPreset.exercise, 'ব্যায়াম');
    expect(form().draft.title, 'ব্যায়াম');
    expect(form().draft.targetMinutes, 30);
    expect(form().draft.repeatDays, WeekdaySet.of([1, 3, 5]));
    expect(form().isDirty, isTrue);
  });

  test('saves once, ignoring a second tap while saving', () async {
    final vm = await open();
    vm.setTitle('  Read  ');
    final first = vm.save();
    expect(form().isSaving, isTrue);
    expect(await vm.save(), isA<SaveIgnored>());
    final saved = await first as Saved;
    expect(form().isDirty, isFalse);

    final goals = await container
        .read(goalRepositoryProvider)
        .watchActive()
        .first;
    expect(goals.single.id, saved.goalId);
    expect(goals.single.title, 'Read');
  });

  test('editing loads the goal and saves changes', () async {
    final vm = await open();
    vm.setTitle('Read');
    final id = (await vm.save() as Saved).goalId;

    final edit = await open(id);
    expect(form(id).draft.title, 'Read');
    expect(form(id).isNew, isFalse);
    edit.setColor(GoalColor.sky);
    expect(form(id).isDirty, isTrue);
    expect(await edit.save(), isA<Saved>());
    final goal = await container
        .read(goalRepositoryProvider)
        .watchGoal(id)
        .first;
    expect(goal!.color, GoalColor.sky);
  });

  test('editing a deleted goal reports it as not found', () async {
    final vm = await open();
    vm.setTitle('Read');
    final id = (await vm.save() as Saved).goalId;
    await container.read(goalRepositoryProvider).delete(id);
    final provider = goalEditorViewModelProvider(id);
    container.listen(provider, (_, _) {});
    await expectLater(container.read(provider.future), throwsA(anything));
    expect(container.read(provider).error, isA<FailureException>());
  });
}
