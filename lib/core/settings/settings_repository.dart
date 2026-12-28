import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../error/failure.dart';
import '../error/result.dart';

/// Persists app-wide preferences. Values are plain strings so this layer has
/// no UI types; the controllers map them to `ThemeMode` and `Locale`.
class SettingsRepository {
  const SettingsRepository(this._prefs);

  final SharedPreferencesWithCache _prefs;

  static const String themeModeKey = 'theme_mode';
  static const String localeKey = 'locale';

  /// Id of the last completed focus session already celebrated.
  static const String celebratedSessionKey = 'focus_celebrated_session';

  /// Whether the notification permission was already asked in context.
  static const String notificationsAskedKey = 'notifications_asked';

  static const Set<String> keys = {
    themeModeKey,
    localeKey,
    celebratedSessionKey,
    notificationsAskedKey,
  };

  /// Reads from the in-memory cache, so it is safe to call during `build`.
  String? read(String key) => _prefs.getString(key);

  /// Writes [value], or removes the key when [value] is null.
  Future<Result<void>> write(String key, String? value) {
    return Result.guard(
      () => value == null ? _prefs.remove(key) : _prefs.setString(key, value),
      onError: (error, stackTrace) =>
          StorageFailure(cause: error, stackTrace: stackTrace),
    );
  }

  /// Opens preferences once at startup, before the first frame.
  static Future<SharedPreferencesWithCache> open() {
    return SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(allowList: keys),
    );
  }
}

/// Overridden in `main()` (and in tests) with an opened instance.
final sharedPreferencesProvider = Provider<SharedPreferencesWithCache>(
  (ref) => throw UnimplementedError('Override sharedPreferencesProvider'),
);

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepository(ref.watch(sharedPreferencesProvider)),
);
