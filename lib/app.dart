import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/database/external_writes.dart';
import 'core/l10n/l10n.dart';
import 'core/router/app_router.dart';
import 'core/settings/locale_controller.dart';
import 'core/settings/theme_mode_controller.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/app_typography.dart';
import 'features/focus/view_models/celebration_controller.dart';
import 'features/focus/view_models/notification_taps.dart';
import 'features/focus/view_models/session_supervisor.dart';
import 'features/focus/view_models/timer_alerts.dart';
import 'features/reminders/view_models/reminder_coordinator.dart';
import 'features/reminders/view_models/reminder_taps.dart';

class GoalApp extends ConsumerWidget {
  const GoalApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Kept alive for the app's lifetime: the active session's checks, its
    // end alert, notification taps and pending celebrations; reminders and
    // the watcher for writes from the action isolate.
    ref.listen(sessionSupervisorProvider, (_, _) {});
    ref.listen(timerAlertsProvider, (_, _) {});
    ref.listen(notificationTapsProvider, (_, _) {});
    ref.listen(celebrationControllerProvider, (_, _) {});
    ref.listen(externalWriteWatcherProvider, (_, _) {});
    ref.listen(reminderCoordinatorProvider, (_, _) {});
    ref.listen(reminderTapsProvider, (_, _) {});
    return MaterialApp.router(
      onGenerateTitle: (context) => context.l10n.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ref.watch(themeModeControllerProvider),
      locale: ref.watch(localeControllerProvider),
      supportedLocales: supportedAppLocales,
      localizationsDelegates: appLocalizationsDelegates,
      localeListResolutionCallback: (preferred, _) =>
          resolveAppLocale(preferred),
      routerConfig: ref.watch(appRouterProvider),
      builder: (context, child) => DefaultTextHeightBehavior(
        textHeightBehavior: AppTypography.heightBehavior,
        child: child!,
      ),
    );
  }
}
