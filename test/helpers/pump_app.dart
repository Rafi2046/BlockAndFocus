import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:drift/native.dart';
import 'package:goal_app/core/database/app_database.dart';
import 'package:goal_app/core/database/external_writes.dart';
import 'package:goal_app/core/error/error_reporter.dart';
import 'package:goal_app/core/l10n/l10n.dart';
import 'package:goal_app/core/notifications/notification_providers.dart';
import 'package:goal_app/core/settings/locale_controller.dart';
import 'package:goal_app/features/focus/view_models/session_supervisor.dart';
import 'package:goal_app/core/settings/settings_repository.dart';
import 'package:goal_app/core/theme/app_theme.dart';
import 'package:goal_app/core/theme/app_typography.dart';
import 'package:goal_app/features/reminders/view_models/reminder_providers.dart';
import 'package:material_ui/material_ui.dart';

import 'fake_notification_service.dart';

import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

/// Opens real preferences backed by memory. Pass [store] to seed or fail.
Future<ProviderContainer> createTestContainer({
  InMemorySharedPreferencesAsync? store,
  FakeNotificationService? notifications,
  List<Override> overrides = const [],
  bool planReminders = false,
}) async {
  SharedPreferencesAsyncPlatform.instance =
      store ?? InMemorySharedPreferencesAsync.empty();
  final prefs = await SettingsRepository.open();
  final container = ProviderContainer(
    retry: noAutomaticRetry,
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      notificationServiceProvider.overrideWithValue(
        notifications ?? FakeNotificationService(),
      ),
      // The supervisor would compare the fake wall clock with a real
      // stopwatch and "see" clock jumps; it has its own tests.
      sessionCheckIntervalProvider.overrideWithValue(const Duration(days: 1)),
      // Reminders and the external-write poll have their own tests; here
      // they would add timers and notifications other tests don't expect.
      reminderAutoPlanProvider.overrideWithValue(planReminders),
      externalWriteWatcherProvider.overrideWithValue(null),
      appDatabaseProvider.overrideWith((ref) {
        final db = AppDatabase(NativeDatabase.memory());
        ref.onDispose(db.close);
        return db;
      }),
      ...overrides,
    ],
  );
  addTearDown(container.dispose);
  return container;
}

extension PumpApp on WidgetTester {
  /// Pumps [child] inside the app's theme and localizations.
  Future<void> pumpThemed(
    Widget child, {
    Locale locale = const Locale('en'),
    ThemeMode themeMode = ThemeMode.light,
    double textScale = 1,
    bool disableAnimations = false,
  }) {
    return pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeMode,
        locale: locale,
        supportedLocales: supportedAppLocales,
        localizationsDelegates: appLocalizationsDelegates,
        builder: (context, child) => DefaultTextHeightBehavior(
          textHeightBehavior: AppTypography.heightBehavior,
          child: child!,
        ),
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(textScale),
              disableAnimations: disableAnimations,
            ),
            child: Scaffold(body: Center(child: child)),
          ),
        ),
      ),
    );
  }
}

/// Ends a full-app widget test cleanly: lets snack bars and periodic timers
/// run out, unmounts the app and disposes [container] (closing the
/// database), then fires the zero-length timers Drift schedules on close.
/// pump() without a duration does not advance fake time.
Future<void> finishApp(WidgetTester tester, ProviderContainer container) async {
  await tester.pump(const Duration(seconds: 10));
  await tester.pumpWidget(const SizedBox.shrink());
  container.dispose();
  await tester.pump(const Duration(milliseconds: 1));
}
