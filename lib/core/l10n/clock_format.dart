import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'generated/app_localizations.dart';

/// Formats a time of day (minutes after midnight) the way the phone shows
/// its clock: 24-hour if the user chose it, else 12-hour. Bangla 12-hour
/// time names the part of the day instead of AM/PM ("রাত ১০:৩০",
/// "সকাল ৭:০০"); English uses AM/PM.
String formatClock(
  int minutes, {
  required AppLocalizations l10n,
  required bool use24Hour,
}) {
  final m = minutes % (24 * 60);
  final time = DateTime(2000, 1, 1, m ~/ 60, m % 60);
  final tag = l10n.localeName;
  if (use24Hour) return DateFormat('HH:mm', tag).format(time);
  if (tag != 'bn') {
    // intl puts a narrow no-break space before AM/PM; the clock and the
    // time picker use a plain one.
    return DateFormat.jm(tag).format(time).replaceAll('\u202F', ' ');
  }
  final part = l10n.clockDayPart(dayPartOf(m ~/ 60));
  return '$part ${DateFormat('h:mm', tag).format(time)}';
}

/// The spoken Bangla part of the day for an hour (0-23): ভোর 4-5,
/// সকাল 6-11, দুপুর 12-14, বিকেল 15-17, সন্ধ্যা 18-19, রাত 20-3.
String dayPartOf(int hour) => switch (hour) {
  >= 4 && < 6 => 'dawn',
  >= 6 && < 12 => 'morning',
  >= 12 && < 15 => 'noon',
  >= 15 && < 18 => 'afternoon',
  >= 18 && < 20 => 'evening',
  _ => 'night',
};

extension ClockFormat on BuildContext {
  /// [formatClock] with this context's language and the phone's 12/24-hour
  /// setting.
  String clock(int minutes) => formatClock(
    minutes,
    l10n: AppLocalizations.of(this),
    use24Hour: MediaQuery.alwaysUse24HourFormatOf(this),
  );
}
