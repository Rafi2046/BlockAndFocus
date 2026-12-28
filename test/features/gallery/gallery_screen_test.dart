import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goal_app/core/l10n/l10n.dart';
import 'package:goal_app/core/settings/locale_controller.dart';
import 'package:goal_app/core/settings/theme_mode_controller.dart';
import 'package:goal_app/core/theme/app_theme.dart';
import 'package:goal_app/features/gallery/views/gallery_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/pump_app.dart';

class _GalleryHost extends ConsumerWidget {
  const _GalleryHost({required this.textScale});

  final double textScale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ref.watch(themeModeControllerProvider),
      locale: ref.watch(localeControllerProvider),
      supportedLocales: supportedAppLocales,
      localizationsDelegates: appLocalizationsDelegates,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: const GalleryScreen(),
    );
  }
}

void main() {
  for (final locale in supportedAppLocales) {
    for (final mode in [ThemeMode.light, ThemeMode.dark]) {
      for (final scale in [1.0, 2.0]) {
        final name = '${locale.languageCode} ${mode.name} ${scale}x';
        testWidgets('renders every section without overflow: $name', (
          tester,
        ) async {
          tester.view.physicalSize = const Size(1080, 2400);
          tester.view.devicePixelRatio = 3;
          addTearDown(tester.view.reset);

          final container = await createTestContainer();
          await container
              .read(localeControllerProvider.notifier)
              .select(locale);
          await container
              .read(themeModeControllerProvider.notifier)
              .select(mode);
          await tester.pumpWidget(
            UncontrolledProviderScope(
              container: container,
              child: _GalleryHost(textScale: scale),
            ),
          );
          await tester.pump();

          final list = find.byType(Scrollable).last;
          for (var i = 0; i < 40; i++) {
            expect(tester.takeException(), isNull);
            await tester.drag(list, const Offset(0, -600));
            await tester.pump();
          }
          expect(tester.takeException(), isNull);
        });
      }
    }
  }

  testWidgets('the toolbar switches the app to dark and Bangla', (
    tester,
  ) async {
    final container = await createTestContainer();
    await container
        .read(localeControllerProvider.notifier)
        .select(const Locale('en'));
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const _GalleryHost(textScale: 1),
      ),
    );
    await tester.pump();

    await tester.tap(find.byType(Switch).at(0));
    await tester.tap(find.byType(Switch).at(1));
    // Spinners in the gallery never settle, so pump past the theme animation.
    await tester.pump(const Duration(seconds: 1));

    expect(container.read(themeModeControllerProvider), ThemeMode.dark);
    expect(container.read(localeControllerProvider), const Locale('bn'));
    expect(find.text('উইজেট গ্যালারি'), findsOneWidget);
  });
}
