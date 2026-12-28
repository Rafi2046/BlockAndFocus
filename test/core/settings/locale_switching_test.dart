import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/app.dart';
import 'package:goal_app/core/settings/locale_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';

import '../../helpers/pump_app.dart';

void main() {
  group('resolveAppLocale', () {
    test('matches on language code', () {
      expect(resolveAppLocale(const [Locale('bn', 'BD')]), const Locale('bn'));
      expect(resolveAppLocale(const [Locale('en', 'GB')]), const Locale('en'));
    });

    test('takes the first supported preference', () {
      final preferred = const [Locale('fr'), Locale('bn'), Locale('en')];
      expect(resolveAppLocale(preferred), const Locale('bn'));
    });

    test('falls back to English for unsupported or missing languages', () {
      expect(resolveAppLocale(const [Locale('ja')]), const Locale('en'));
      expect(resolveAppLocale(const []), const Locale('en'));
      expect(resolveAppLocale(null), const Locale('en'));
    });
  });

  test('persists the choice and restores it on the next launch', () async {
    final store = InMemorySharedPreferencesAsync.empty();
    final first = await createTestContainer(store: store);
    expect(first.read(localeControllerProvider), isNull);
    await first
        .read(localeControllerProvider.notifier)
        .select(const Locale('bn'));

    final second = await createTestContainer(store: store);
    expect(second.read(localeControllerProvider), const Locale('bn'));

    await second.read(localeControllerProvider.notifier).select(null);
    final third = await createTestContainer(store: store);
    expect(third.read(localeControllerProvider), isNull);
  });

  testWidgets('switching language re-renders the UI at runtime', (
    tester,
  ) async {
    final container = await createTestContainer();
    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const GoalApp()),
    );
    await container
        .read(localeControllerProvider.notifier)
        .select(const Locale('en'));
    await tester.pumpAndSettle();
    expect(find.text('Lege Thako'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);

    await container
        .read(localeControllerProvider.notifier)
        .select(const Locale('bn'));
    await tester.pumpAndSettle();
    expect(find.text('লেগে থাকো'), findsOneWidget);
    expect(find.text('সেটিংস'), findsOneWidget);
    expect(find.text('Settings'), findsNothing);
  });
}
