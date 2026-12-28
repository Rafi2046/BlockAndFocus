import 'package:intl/intl.dart' show NumberFormat;
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../theme/theme_context.dart';

/// A countdown such as 05:00 or 1:05:00 in the locale's digits. Each digit
/// sits in a cell as wide as the widest digit, so the time never shifts as
/// it changes: Bangla digits have no tabular figures in either font.
///
/// Screen readers hear "12 minutes left", updated at most once a minute.
class TimeDisplay extends StatelessWidget {
  const TimeDisplay({super.key, required this.seconds, this.style});

  final int seconds;
  final TextStyle? style;

  /// Latin text of [seconds]: m:ss below an hour (mm:ss), h:mm:ss above.
  static String format(int seconds) {
    final s = seconds < 0 ? 0 : seconds;
    final h = s ~/ 3600;
    final m = (s % 3600) ~/ 60;
    final sec = s % 60;
    String two(int v) => v.toString().padLeft(2, '0');
    return h > 0 ? '$h:${two(m)}:${two(sec)}' : '${two(m)}:${two(sec)}';
  }

  /// The locale's digits 0-9.
  static List<String> digitsFor(String localeTag) {
    final format = NumberFormat('0', localeTag);
    return [for (var d = 0; d < 10; d++) format.format(d)];
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = style ?? context.textStyles.numeral;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final digits = digitsFor(locale);
    final scaler = MediaQuery.textScalerOf(context);
    final cell = _widest(digits, textStyle, scaler);
    final minutesLeft = (seconds.clamp(0, 1 << 30) + 59) ~/ 60;

    return Semantics(
      label: context.l10n.focusTimeLeft(minutesLeft),
      liveRegion: true,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final char in format(seconds).split(''))
            if (char == ':')
              Text(':', style: textStyle, textScaler: scaler)
            else
              SizedBox(
                width: cell,
                child: Text(
                  digits[int.parse(char)],
                  style: textStyle,
                  textScaler: scaler,
                  textAlign: TextAlign.center,
                ),
              ),
        ],
      ),
    );
  }

  static double _widest(List<String> digits, TextStyle style, TextScaler s) {
    var widest = 0.0;
    for (final digit in digits) {
      final painter = TextPainter(
        text: TextSpan(text: digit, style: style),
        textDirection: TextDirection.ltr,
        textScaler: s,
      )..layout();
      if (painter.width > widest) widest = painter.width;
      painter.dispose();
    }
    return widest.ceilToDouble();
  }
}
