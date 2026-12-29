import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Adds each bundled font's license to the app's licenses page.
void registerFontLicenses() {
  const fonts = {
    'Anek Bangla': 'assets/licenses/AnekBangla-OFL.txt',
    'Hind Siliguri': 'assets/licenses/HindSiliguri-OFL.txt',
  };
  LicenseRegistry.addLicense(() async* {
    for (final MapEntry(key: name, value: path) in fonts.entries) {
      yield LicenseEntryWithLineBreaks([
        name,
      ], await rootBundle.loadString(path));
    }
  });
}
