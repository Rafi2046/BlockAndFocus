// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Lege Thako';

  @override
  String get navToday => 'Today';

  @override
  String get navStreak => 'Streak';

  @override
  String get navSettings => 'Settings';

  @override
  String get todayEmptyTitle => 'Nothing here? Then who do I nag?';

  @override
  String get todayEmptyMessage =>
      'Pick one thing to do every day. I\'ll keep reminding you until it\'s done.';

  @override
  String get streakEmptyTitle => 'Your streak starts here';

  @override
  String get streakEmptyMessage =>
      'Finish today\'s goal and day one starts counting.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsTheme => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageBangla => 'বাংলা';

  @override
  String get settingsOpenGallery => 'Widget gallery';

  @override
  String get settingsSaveFailed =>
      'Couldn\'t save your setting. It applies until you close the app.';

  @override
  String get actionRetry => 'Try again';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionContinue => 'Continue';

  @override
  String get actionDelete => 'Delete';

  @override
  String get loading => 'Loading';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get errorStorage =>
      'We couldn\'t read or save your data on this phone.';

  @override
  String get errorValidation => 'Please check what you entered.';

  @override
  String get errorNotFound => 'This goal isn\'t available any more.';

  @override
  String get errorUnexpected =>
      'An unexpected problem came up. Please try again.';

  @override
  String get fatalErrorMessage => 'This part of the app couldn\'t load.';

  @override
  String streakDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days',
      one: '1 day',
      zero: 'No days yet',
    );
    return '$_temp0';
  }

  @override
  String streakBadgeLabel(String days) {
    return 'Streak: $days';
  }

  @override
  String get streakInactiveHint => 'Not completed today';

  @override
  String progressLabel(String percent) {
    return '$percent complete';
  }

  @override
  String get galleryTitle => 'Widget gallery';

  @override
  String get galleryDarkMode => 'Dark';

  @override
  String get galleryBangla => 'বাংলা';

  @override
  String get galleryLargeText => '200% text';

  @override
  String get galleryButtons => 'Buttons';

  @override
  String get galleryCards => 'Cards';

  @override
  String get galleryProgress => 'Progress ring';

  @override
  String get galleryStreak => 'Streak badge';

  @override
  String get galleryStates => 'Screen states';

  @override
  String get galleryTypography => 'Typography';

  @override
  String get gallerySheet => 'Bottom sheet';

  @override
  String get galleryPrimary => 'Start focus';

  @override
  String get gallerySecondary => 'Edit goal';

  @override
  String get galleryText => 'Skip for now';

  @override
  String get galleryDestructive => 'Delete goal';

  @override
  String get galleryLoadingButton => 'Saving';

  @override
  String get galleryDisabled => 'Disabled';

  @override
  String get galleryCardTitle => 'Read a book';

  @override
  String get galleryCardBody => '20 minutes a day';

  @override
  String get galleryOpenSheet => 'Open bottom sheet';

  @override
  String get gallerySheetTitle => 'Delete this goal?';

  @override
  String get gallerySheetBody =>
      'Your streak history stays. You can set a new goal any time.';

  @override
  String get gallerySampleLong =>
      'Small steps every day add up. Keep going, even on the days it feels slow, because showing up is what builds the habit.';

  @override
  String get gallerySampleConjuncts =>
      'ক্ষ্ম স্ত্র ন্ত্র ঙ্ক্ষ র্ক্স শ্রী দ্ধি ক্তৃ ষ্ণু হৃদয় রূপ কৃতজ্ঞ উজ্জ্বল স্বপ্ন';

  @override
  String todaySummary(int done, int total) {
    final intl.NumberFormat doneNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String doneString = doneNumberFormat.format(done);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$doneString of $totalString done';
  }

  @override
  String goalMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString min',
      one: '1 min',
    );
    return '$_temp0';
  }

  @override
  String get goalMarkDone => 'I did it';

  @override
  String get goalUndo => 'Undo';

  @override
  String get goalDoneLabel => 'Done';

  @override
  String get goalPendingLabel => 'Not done yet';

  @override
  String get addGoal => 'Add goal';

  @override
  String get archivedGoalsTitle => 'Archived goals';

  @override
  String get todayNothingTitle => 'Day off';

  @override
  String get todayNothingMessage =>
      'Nothing scheduled today. Rest up, I\'ll be back next time.';

  @override
  String todayNextOn(String day) {
    return 'Next: $day';
  }

  @override
  String get todayAllDoneTitle => 'All done for today';

  @override
  String get todayAllDoneMessage =>
      'I\'ll leave you alone today. Back tomorrow.';

  @override
  String get editorNewTitle => 'New goal';

  @override
  String get editorEditTitle => 'Edit goal';

  @override
  String get editorSave => 'Save';

  @override
  String get editorPresets => 'Start from';

  @override
  String get presetRead => 'Read';

  @override
  String get presetLanguage => 'Learn a language';

  @override
  String get presetExercise => 'Exercise';

  @override
  String get presetStudy => 'Study';

  @override
  String get fieldTitle => 'Goal';

  @override
  String get fieldTitleHint => 'e.g. Read a book';

  @override
  String get fieldIcon => 'Icon';

  @override
  String get fieldColor => 'Color';

  @override
  String get fieldMinutes => 'Daily target';

  @override
  String get fieldDays => 'Repeat on';

  @override
  String get minutesCustom => 'Custom';

  @override
  String get minutesCustomLabel => 'Minutes';

  @override
  String get errorTitleEmpty => 'Give your goal a name.';

  @override
  String errorTitleTooLong(int max) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Use $maxString characters or fewer.';
  }

  @override
  String errorMinutesRange(int min, int max) {
    final intl.NumberFormat minNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String minString = minNumberFormat.format(min);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return 'Choose between $minString and $maxString minutes.';
  }

  @override
  String get errorNoDays => 'Pick at least one day.';

  @override
  String titleCounter(int count, int max) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return '$countString/$maxString';
  }

  @override
  String get discardTitle => 'Discard changes?';

  @override
  String get discardBody => 'Your edits to this goal won\'t be saved.';

  @override
  String get discardConfirm => 'Discard';

  @override
  String get keepEditing => 'Keep editing';

  @override
  String get selectedLabel => 'Selected';

  @override
  String get iconBook => 'Book';

  @override
  String get iconLanguage => 'Language';

  @override
  String get iconExercise => 'Exercise';

  @override
  String get iconStudy => 'Study';

  @override
  String get iconMeditate => 'Meditate';

  @override
  String get iconWater => 'Water';

  @override
  String get iconMusic => 'Music';

  @override
  String get iconCode => 'Code';

  @override
  String get iconWrite => 'Write';

  @override
  String get iconWalk => 'Walk';

  @override
  String get iconArt => 'Art';

  @override
  String get iconSleep => 'Sleep';

  @override
  String get colorTerracotta => 'Terracotta';

  @override
  String get colorHoney => 'Honey';

  @override
  String get colorSage => 'Sage';

  @override
  String get colorTeal => 'Teal';

  @override
  String get colorSky => 'Sky';

  @override
  String get colorSlate => 'Slate';

  @override
  String get detailsLastSevenDays => 'Last 7 days';

  @override
  String get detailsRepeat => 'Repeats';

  @override
  String get everyDay => 'Every day';

  @override
  String get goalArchive => 'Archive';

  @override
  String get goalRestore => 'Restore';

  @override
  String get goalDelete => 'Delete goal';

  @override
  String get goalEdit => 'Edit';

  @override
  String get deleteGoalTitle => 'Delete this goal?';

  @override
  String get deleteGoalBody =>
      'It disappears from your lists. Its history stays, so your streak stays accurate.';

  @override
  String get goalArchivedNotice => 'Goal archived';

  @override
  String get goalRestoredNotice => 'Goal restored';

  @override
  String get goalDeletedNotice => 'Goal deleted';

  @override
  String get archivedEmptyTitle => 'No archived goals';

  @override
  String get archivedEmptyMessage =>
      'Goals you archive rest here. Restore one any time.';

  @override
  String get archivedBadge => 'Archived';

  @override
  String get statusCompleted => 'Done';

  @override
  String get statusMissed => 'Missed';

  @override
  String get statusPending => 'Not done yet';

  @override
  String get statusRestDay => 'Rest day';

  @override
  String get statusBeforeStart => 'Before start';

  @override
  String get statusNoRecord => 'No record';

  @override
  String dayStatusLabel(String day, String status) {
    return '$day: $status';
  }

  @override
  String repeatsOn(String days) {
    return 'Repeats: $days';
  }

  @override
  String get errorSessionActive => 'Finish or end the focus session first.';

  @override
  String focusTimeLeft(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString minutes left',
      one: '1 minute left',
      zero: 'Less than a minute left',
    );
    return '$_temp0';
  }

  @override
  String get focusPause => 'Pause';

  @override
  String get focusResume => 'Resume';

  @override
  String get focusEnd => 'End session';

  @override
  String get focusPaused => 'Paused';

  @override
  String get focusEndTitle => 'Stop here for today?';

  @override
  String get focusEndBody => 'The time you\'ve put in still counts.';

  @override
  String get focusKeepGoing => 'Keep going';

  @override
  String get focusCompleteTitle => 'Goal reached!';

  @override
  String get focusCompleteBody => 'You stuck with it today. Nap time for me.';

  @override
  String get focusDone => 'Done';

  @override
  String get focusEndedTitle => 'Stopped for now';

  @override
  String get focusEndedBody => 'What you did is counted.';

  @override
  String focusForDay(String day) {
    return 'Counts toward $day';
  }

  @override
  String get focusClose => 'Close';

  @override
  String get goalStart => 'Start';

  @override
  String get goalContinue => 'Continue';

  @override
  String get goalBackToSession => 'Back to session';

  @override
  String get conflictTitle => 'A session is already running';

  @override
  String conflictBody(String goal) {
    return '“$goal” is in progress. Go back to it, or end it and start this one.';
  }

  @override
  String get conflictReturn => 'Go back to it';

  @override
  String get conflictEndAndStart => 'End it and start this';

  @override
  String miniBarOpen(String goal) {
    return 'Open focus session: $goal';
  }

  @override
  String get notifChannelName => 'Focus timer';

  @override
  String get notifChannelDescription =>
      'Tells you when a focus session reaches its target.';

  @override
  String notifFocusDoneTitle(String goal) {
    return 'Done: $goal';
  }

  @override
  String get notifFocusDoneBody => 'That\'s today\'s done. I\'ll be quiet now.';

  @override
  String get permTitle => 'Get a heads-up when time\'s up?';

  @override
  String get permBody =>
      'I\'ll send one notification when your session reaches its target, even if the app is closed. The timer works either way.';

  @override
  String get permAllow => 'Yes, tell me';

  @override
  String get permNotNow => 'Not now';

  @override
  String get settingsPreciseAlerts => 'Precise end alerts';

  @override
  String get settingsPreciseAlertsBody =>
      'Alerts may arrive a few minutes late. Tap to allow exact alarms.';

  @override
  String get kakuNotStarted => 'Not started yet? I\'m right here, waiting.';

  @override
  String get kakuStarted => 'You\'ve started. Now finish it.';

  @override
  String get kakuRunning => 'It\'s running. I\'m keeping watch.';

  @override
  String get kakuEmpty => 'Caw?';

  @override
  String get kakuFocus => 'I\'ll sit quietly. You get on with it.';

  @override
  String get kakuPaused => 'Taking a break? Not too long, mind.';

  @override
  String get galleryKaku => 'Kaku';
}
