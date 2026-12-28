import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../settings/locale_controller.dart';
import 'l10n.dart';

/// The system's preferred locales, kept current while the app runs.
class SystemLocales extends Notifier<List<Locale>> with WidgetsBindingObserver {
  @override
  List<Locale> build() {
    WidgetsBinding.instance.addObserver(this);
    ref.onDispose(() => WidgetsBinding.instance.removeObserver(this));
    return PlatformDispatcher.instance.locales;
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    state = locales ?? const [];
  }
}

final systemLocalesProvider = NotifierProvider<SystemLocales, List<Locale>>(
  SystemLocales.new,
);

/// The language the app is shown in: the user's choice, else the system's.
final appLocaleProvider = Provider<Locale>(
  (ref) =>
      ref.watch(localeControllerProvider) ??
      resolveAppLocale(ref.watch(systemLocalesProvider)),
);

/// Strings for text built outside widgets, such as notifications.
final appL10nProvider = Provider<AppLocalizations>(
  (ref) => lookupAppLocalizations(ref.watch(appLocaleProvider)),
);
