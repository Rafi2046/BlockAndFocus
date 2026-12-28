import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../error/result.dart';
import 'settings_repository.dart';

/// The user's theme choice. Applies immediately, then persists.
class ThemeModeController extends Notifier<ThemeMode> {
  SettingsRepository get _repository => ref.read(settingsRepositoryProvider);

  @override
  ThemeMode build() {
    final stored = _repository.read(SettingsRepository.themeModeKey);
    return ThemeMode.values.asNameMap()[stored] ?? ThemeMode.system;
  }

  /// Returns the save result so the view can tell the user if it didn't stick.
  Future<Result<void>> select(ThemeMode mode) {
    state = mode;
    return _repository.write(SettingsRepository.themeModeKey, mode.name);
  }
}

final themeModeControllerProvider =
    NotifierProvider<ThemeModeController, ThemeMode>(ThemeModeController.new);
