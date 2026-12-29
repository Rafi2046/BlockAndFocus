// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'লেগে থাকো';

  @override
  String get navToday => 'আজ';

  @override
  String get navStreak => 'টানা দিন';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get todayEmptyTitle => 'কিছুই নেই? তাহলে কাকে জ্বালাব?';

  @override
  String get todayEmptyMessage =>
      'রোজ একটা কাজ ঠিক করো: বই, হাঁটা, তিলাওয়াত, যা খুশি। হয়ে না যাওয়া পর্যন্ত আমি মনে করিয়ে দিতে থাকব।';

  @override
  String get streakEmptyTitle => 'টানা দিনের হিসাব এখানে থাকবে';

  @override
  String get streakEmptyMessage =>
      'আজকের কাজটা সেরে ফেলো, প্রথম দিনটা গোনা শুরু হবে।';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get settingsTheme => 'থিম';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeLight => 'লাইট';

  @override
  String get themeDark => 'ডার্ক';

  @override
  String get settingsLanguage => 'ভাষা';

  @override
  String get languageSystem => 'সিস্টেম';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageBangla => 'বাংলা';

  @override
  String get settingsOpenGallery => 'উইজেট গ্যালারি';

  @override
  String get settingsSaveFailed =>
      'সেটিংটা সেভ হলো না। অ্যাপ বন্ধ না করা পর্যন্ত এভাবেই থাকবে।';

  @override
  String get actionRetry => 'আবার চেষ্টা করো';

  @override
  String get actionCancel => 'বাতিল';

  @override
  String get actionContinue => 'চালিয়ে যাও';

  @override
  String get actionDelete => 'মুছে ফেলো';

  @override
  String get loading => 'লোড হচ্ছে';

  @override
  String get errorTitle => 'কোথাও একটা গোলমাল হয়েছে';

  @override
  String get errorStorage => 'ফোনে তোমার তথ্য পড়া বা সেভ করা গেল না।';

  @override
  String get errorValidation => 'যা লিখেছ, একবার দেখে নাও।';

  @override
  String get errorNotFound => 'এই কাজটা আর খুঁজে পাচ্ছি না।';

  @override
  String get errorUnexpected => 'হঠাৎ একটা সমস্যা হলো। আবার চেষ্টা করো।';

  @override
  String get fatalErrorMessage => 'অ্যাপের এই অংশটা খোলা গেল না।';

  @override
  String streakDays(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString দিন',
      zero: 'এখনও কোনো দিন নেই',
    );
    return '$_temp0';
  }

  @override
  String streakBadgeLabel(String days) {
    return 'টানা দিন: $days';
  }

  @override
  String get streakInactiveHint => 'আজকেরটা এখনও হয়নি';

  @override
  String progressLabel(String percent) {
    return '$percent হয়েছে';
  }

  @override
  String get galleryTitle => 'উইজেট গ্যালারি';

  @override
  String get galleryDarkMode => 'ডার্ক';

  @override
  String get galleryBangla => 'বাংলা';

  @override
  String get galleryLargeText => '২০০% লেখা';

  @override
  String get galleryButtons => 'বোতাম';

  @override
  String get galleryCards => 'কার্ড';

  @override
  String get galleryProgress => 'অগ্রগতির বৃত্ত';

  @override
  String get galleryStreak => 'স্ট্রিক ব্যাজ';

  @override
  String get galleryStates => 'স্ক্রিনের অবস্থা';

  @override
  String get galleryTypography => 'লেখার ধরন';

  @override
  String get gallerySheet => 'নিচের শিট';

  @override
  String get galleryPrimary => 'শুরু করি';

  @override
  String get gallerySecondary => 'কাজটা বদলাও';

  @override
  String get galleryText => 'এখন নয়';

  @override
  String get galleryDestructive => 'কাজটা মুছে ফেলো';

  @override
  String get galleryLoadingButton => 'সেভ হচ্ছে';

  @override
  String get galleryDisabled => 'বন্ধ';

  @override
  String get galleryCardTitle => 'বই পড়া';

  @override
  String get galleryCardBody => 'প্রতিদিন ২০ মিনিট';

  @override
  String get galleryOpenSheet => 'নিচের শিট খোলো';

  @override
  String get gallerySheetTitle => 'কাজটা মুছে ফেলবে?';

  @override
  String get gallerySheetBody =>
      'টানা দিনের হিসাব থেকে যাবে। যখন খুশি নতুন কাজ ঠিক করতে পারবে।';

  @override
  String get gallerySampleLong =>
      'রোজকার ছোট ছোট কাজ মিলেই বড় পরিবর্তন আসে। যেদিন গতি কম মনে হয়, সেদিনও থেমো না, রোজ হাজির থাকাটাই অভ্যাস গড়ে।';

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

    return '$totalStringটার মধ্যে $doneStringটা হলো';
  }

  @override
  String goalMinutes(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString মিনিট',
    );
    return '$_temp0';
  }

  @override
  String get goalMarkDone => 'করে ফেলেছি';

  @override
  String get goalUndo => 'ফিরিয়ে নাও';

  @override
  String get goalDoneLabel => 'হয়ে গেছে';

  @override
  String get goalPendingLabel => 'এখনও বাকি';

  @override
  String get addGoal => 'কাজ যোগ করো';

  @override
  String get archivedGoalsTitle => 'তুলে রাখা কাজ';

  @override
  String get todayNothingTitle => 'আজ ছুটি';

  @override
  String get todayNothingMessage =>
      'আজ কোনো কাজ নেই। জিরিয়ে নাও, পরের দিন আবার আসব।';

  @override
  String todayNextOn(String day) {
    return 'পরের দিন: $day';
  }

  @override
  String get todayAllDoneTitle => 'সব হয়ে গেছে।';

  @override
  String get todayAllDoneMessage => 'আজ আর জ্বালাব না। কাল আবার আসছি।';

  @override
  String get editorNewTitle => 'নতুন কাজ';

  @override
  String get editorEditTitle => 'কাজটা বদলাও';

  @override
  String get editorSave => 'সেভ করো';

  @override
  String get editorPresets => 'চাইলে এখান থেকে নাও';

  @override
  String get presetRead => 'বই পড়া';

  @override
  String get presetLanguage => 'ভাষা শেখা';

  @override
  String get presetExercise => 'ব্যায়াম';

  @override
  String get presetStudy => 'পড়াশোনা';

  @override
  String get fieldTitle => 'কী করবে?';

  @override
  String get fieldTitleHint => 'যেমন: বই পড়া';

  @override
  String get fieldIcon => 'আইকন';

  @override
  String get fieldColor => 'রং';

  @override
  String get fieldMinutes => 'রোজ কতক্ষণ';

  @override
  String get fieldDays => 'কোন কোন দিন';

  @override
  String get minutesCustom => 'নিজে লেখো';

  @override
  String get minutesCustomLabel => 'মিনিট';

  @override
  String get errorTitleEmpty => 'কাজটার একটা নাম দাও।';

  @override
  String errorTitleTooLong(int max) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return '$maxString অক্ষরের মধ্যে লেখো।';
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

    return '$minString থেকে $maxString মিনিটের মধ্যে বেছে নাও।';
  }

  @override
  String get errorNoDays => 'অন্তত একটা দিন বেছে নাও।';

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
  String get discardTitle => 'বদলগুলো বাদ দেবে?';

  @override
  String get discardBody => 'এই কাজে যা বদলেছ, সেভ হবে না।';

  @override
  String get discardConfirm => 'বাদ দাও';

  @override
  String get keepEditing => 'আরও বদলাই';

  @override
  String get selectedLabel => 'বাছা হয়েছে';

  @override
  String get iconBook => 'বই';

  @override
  String get iconLanguage => 'ভাষা';

  @override
  String get iconExercise => 'ব্যায়াম';

  @override
  String get iconStudy => 'পড়াশোনা';

  @override
  String get iconMeditate => 'ধ্যান';

  @override
  String get iconWater => 'পানি';

  @override
  String get iconMusic => 'গান';

  @override
  String get iconCode => 'কোড';

  @override
  String get iconWrite => 'লেখা';

  @override
  String get iconWalk => 'হাঁটা';

  @override
  String get iconArt => 'আঁকা';

  @override
  String get iconSleep => 'ঘুম';

  @override
  String get colorTerracotta => 'পোড়ামাটি';

  @override
  String get colorHoney => 'মধু';

  @override
  String get colorSage => 'পাতা';

  @override
  String get colorTeal => 'টিল';

  @override
  String get colorSky => 'আকাশি';

  @override
  String get colorSlate => 'স্লেট';

  @override
  String get detailsLastSevenDays => 'গত ৭ দিন';

  @override
  String get detailsRepeat => 'কোন কোন দিন';

  @override
  String get everyDay => 'প্রতিদিন';

  @override
  String get goalArchive => 'তুলে রাখো';

  @override
  String get goalRestore => 'ফিরিয়ে আনো';

  @override
  String get goalDelete => 'কাজটা মুছে ফেলো';

  @override
  String get goalEdit => 'বদলাও';

  @override
  String get deleteGoalTitle => 'কাজটা মুছে ফেলবে?';

  @override
  String get deleteGoalBody =>
      'তালিকা থেকে সরে যাবে, কিন্তু আগের হিসাব থেকে যাবে। টানা দিন ঠিক থাকবে।';

  @override
  String get goalArchivedNotice => 'কাজটা তুলে রাখা হলো';

  @override
  String get goalRestoredNotice => 'কাজটা ফিরিয়ে আনা হলো';

  @override
  String get goalDeletedNotice => 'কাজটা মুছে ফেলা হলো';

  @override
  String get archivedEmptyTitle => 'তুলে রাখা কিছু নেই';

  @override
  String get archivedEmptyMessage =>
      'যে কাজ তুলে রাখবে, এখানে থাকবে। যখন খুশি ফিরিয়ে আনতে পারবে।';

  @override
  String get archivedBadge => 'তুলে রাখা';

  @override
  String get statusCompleted => 'হয়েছে';

  @override
  String get statusMissed => 'হয়নি';

  @override
  String get statusPending => 'বাকি';

  @override
  String get statusRestDay => 'ছুটি';

  @override
  String get statusBeforeStart => 'শুরুর আগে';

  @override
  String get statusNoRecord => 'হিসাব নেই';

  @override
  String dayStatusLabel(String day, String status) {
    return '$day: $status';
  }

  @override
  String repeatsOn(String days) {
    return 'কোন কোন দিন: $days';
  }

  @override
  String get errorSessionActive => 'আগে চলতি সেশনটা শেষ করো।';

  @override
  String focusTimeLeft(int minutes) {
    final intl.NumberFormat minutesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String minutesString = minutesNumberFormat.format(minutes);

    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutesString মিনিট বাকি',
      zero: 'এক মিনিটের কম বাকি',
    );
    return '$_temp0';
  }

  @override
  String get focusPause => 'একটু থামি';

  @override
  String get focusResume => 'আবার শুরু';

  @override
  String get focusEnd => 'শেষ করি';

  @override
  String get focusPaused => 'থেমে আছে';

  @override
  String get focusEndTitle => 'আজ এখানেই থামবে?';

  @override
  String get focusEndBody => 'এতক্ষণ যা করেছ, সেটা গোনা থাকবে।';

  @override
  String get focusKeepGoing => 'না, চালিয়ে যাই';

  @override
  String get focusCompleteTitle => 'হয়ে গেছে!';

  @override
  String get focusCompleteBody => 'আজও লেগে ছিলে। এবার আমি একটু ঘুমাই।';

  @override
  String get focusDone => 'ঠিক আছে';

  @override
  String get focusEndedTitle => 'আজকের মতো থামলে';

  @override
  String get focusEndedBody => 'যতটুকু করেছ, গোনা হয়ে গেছে।';

  @override
  String focusForDay(String day) {
    return '$day-এর হিসাবে গোনা হবে';
  }

  @override
  String get focusClose => 'বন্ধ করো';

  @override
  String get goalStart => 'শুরু করি';

  @override
  String get goalContinue => 'আবার ধরি';

  @override
  String get goalBackToSession => 'সেশনে ফিরি';

  @override
  String get conflictTitle => 'আরেকটা সেশন চলছে';

  @override
  String conflictBody(String goal) {
    return '“$goal” চলছে। ওটাতে ফিরে যাও, নাহলে ওটা থামিয়ে এটা শুরু করো।';
  }

  @override
  String get conflictReturn => 'ওটাতে ফিরি';

  @override
  String get conflictEndAndStart => 'ওটা থামিয়ে এটা শুরু করি';

  @override
  String miniBarOpen(String goal) {
    return 'ফোকাস সেশন খোলো: $goal';
  }

  @override
  String get notifChannelName => 'ফোকাস টাইমার';

  @override
  String get notifChannelDescription => 'সেশনের সময় পূরণ হলে জানায়।';

  @override
  String notifFocusDoneTitle(String goal) {
    return 'হয়ে গেছে: $goal';
  }

  @override
  String get notifFocusDoneBody => 'আজকেরটা শেষ। আমি এবার চুপ।';

  @override
  String get permTitle => 'সময় হলে জানিয়ে দেব?';

  @override
  String get permBody =>
      'সেশনের সময় পূরণ হলে একটা নোটিফিকেশন পাঠাব, অ্যাপ বন্ধ থাকলেও। না দিলেও টাইমার চলবে।';

  @override
  String get permAllow => 'হ্যাঁ, জানিও';

  @override
  String get permNotNow => 'এখন না';

  @override
  String get settingsPreciseAlerts => 'একদম ঠিক সময়ে জানাও';

  @override
  String get settingsPreciseAlertsBody =>
      'নোটিফিকেশন কয়েক মিনিট দেরিতে আসতে পারে। একদম ঠিক সময়ে পেতে এখানে ট্যাপ করে অনুমতি দাও।';

  @override
  String get kakuNotStarted => 'এখনও শুরুই করোনি? আমি কিন্তু বসে আছি।';

  @override
  String get kakuStarted => 'শুরু তো করেছ। শেষটাও করে ফেলো।';

  @override
  String get kakuRunning => 'চলছে, চলুক। আমি পাহারায় আছি।';

  @override
  String get kakuEmpty => 'কা?';

  @override
  String get kakuFocus => 'চুপ করে বসে আছি। তুমি কাজটা করো।';

  @override
  String get kakuPaused => 'থামলে? বেশিক্ষণ না কিন্তু।';

  @override
  String get galleryKaku => 'কাকু';
}
