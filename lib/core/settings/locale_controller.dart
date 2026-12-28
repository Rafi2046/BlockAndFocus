import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../error/result.dart';
import 'settings_repository.dart';

/// Languages the app ships, English first: it is the fallback.
const List<Locale> supportedAppLocales = [Locale('en'), Locale('bn')];

/// Picks the first of the device's [preferred] languages the app supports,
/// matching on language code only, and falls back to English.
Locale resolveAppLocale(List<Locale>? preferred) {
  for (final locale in preferred ?? const <Locale>[]) {
    for (final supported in supportedAppLocales) {
      if (supported.languageCode == locale.languageCode) return supported;
    }
  }
  return supportedAppLocales.first;
}

/// The user's language choice. Null means "follow the system".
class LocaleController extends Notifier<Locale?> {
  SettingsRepository get _repository => ref.read(settingsRepositoryProvider);

  @override
  Locale? build() {
    final stored = _repository.read(SettingsRepository.localeKey);
    for (final locale in supportedAppLocales) {
      if (locale.languageCode == stored) return locale;
    }
    return null;
  }

  Future<Result<void>> select(Locale? locale) {
    state = locale;
    return _repository.write(
      SettingsRepository.localeKey,
      locale?.languageCode,
    );
  }
}

final localeControllerProvider = NotifierProvider<LocaleController, Locale?>(
  LocaleController.new,
);
