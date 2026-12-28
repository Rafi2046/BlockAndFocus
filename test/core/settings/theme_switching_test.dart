import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/app.dart';
import 'package:goal_app/core/error/result.dart';
import 'package:goal_app/core/settings/settings_repository.dart';
import 'package:goal_app/core/settings/theme_mode_controller.dart';
import 'package:goal_app/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/types.dart';

import '../../helpers/pump_app.dart';

/// Reads fine, refuses every write.
base class _ReadOnlyStore extends InMemorySharedPreferencesAsync {
  _ReadOnlyStore() : super.empty();

  @override
  Future<bool> setString(
    String key,
    String value,
    SharedPreferencesOptions options,
  ) => Future<bool>.error(StateError("disk full"));
}

void main() {
  test('defaults to system and persists a choice', () async {
    final container = await createTestContainer();
    expect(container.read(themeModeControllerProvider), ThemeMode.system);

    final result = await container
        .read(themeModeControllerProvider.notifier)
        .select(ThemeMode.dark);

    expect(result, isA<Ok<void>>());
    expect(container.read(themeModeControllerProvider), ThemeMode.dark);
    final stored = container
        .read(settingsRepositoryProvider)
        .read(SettingsRepository.themeModeKey);
    expect(stored, 'dark');
  });

  test('restores the stored choice on the next launch', () async {
    final store = InMemorySharedPreferencesAsync.empty();
    final first = await createTestContainer(store: store);
    await first
        .read(themeModeControllerProvider.notifier)
        .select(ThemeMode.light);

    final second = await createTestContainer(store: store);
    expect(second.read(themeModeControllerProvider), ThemeMode.light);
  });

  test('applies the choice even when saving fails', () async {
    final container = await createTestContainer(store: _ReadOnlyStore());
    final result = await container
        .read(themeModeControllerProvider.notifier)
        .select(ThemeMode.dark);

    expect(result, isA<Err<void>>());
    expect(container.read(themeModeControllerProvider), ThemeMode.dark);
  });

  testWidgets('switching repaints the app with the dark tokens', (
    tester,
  ) async {
    final container = await createTestContainer();
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    await tester.pumpAndSettle();

    Color background() =>
        Theme.of(tester.element(find.byType(NavigationBar)))
            .scaffoldBackgroundColor;

    await container
        .read(themeModeControllerProvider.notifier)
        .select(ThemeMode.light);
    await tester.pumpAndSettle();
    expect(background(), AppColors.light.background);

    await container
        .read(themeModeControllerProvider.notifier)
        .select(ThemeMode.dark);
    await tester.pumpAndSettle();
    expect(background(), AppColors.dark.background);
  });
}
