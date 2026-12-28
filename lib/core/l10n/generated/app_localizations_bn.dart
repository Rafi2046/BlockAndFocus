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
  String get navStreak => 'স্ট্রিক';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String get todayEmptyTitle => 'এখনও কোনো লক্ষ্য নেই';

  @override
  String get todayEmptyMessage =>
      'একটি দৈনিক লক্ষ্য ঠিক করুন, আমরা আপনাকে লেগে থাকতে সাহায্য করব।';

  @override
  String get streakEmptyTitle => 'আপনার স্ট্রিক এখান থেকে শুরু';

  @override
  String get streakEmptyMessage =>
      'আজকের লক্ষ্য পূরণ করে প্রথম দিনটি জ্বালিয়ে দিন।';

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
      'সেটিংটি সংরক্ষণ করা যায়নি। অ্যাপ বন্ধ না করা পর্যন্ত এটি চালু থাকবে।';

  @override
  String get actionRetry => 'আবার চেষ্টা করুন';

  @override
  String get actionCancel => 'বাতিল';

  @override
  String get actionContinue => 'চালিয়ে যান';

  @override
  String get actionDelete => 'মুছে ফেলুন';

  @override
  String get loading => 'লোড হচ্ছে';

  @override
  String get errorTitle => 'কিছু একটা সমস্যা হয়েছে';

  @override
  String get errorStorage => 'এই ফোনে আপনার তথ্য পড়া বা সংরক্ষণ করা যায়নি।';

  @override
  String get errorValidation => 'আপনি যা লিখেছেন তা একবার দেখে নিন।';

  @override
  String get errorNotFound => 'এই লক্ষ্যটি আর পাওয়া যাচ্ছে না।';

  @override
  String get errorUnexpected =>
      'একটি অপ্রত্যাশিত সমস্যা হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get fatalErrorMessage => 'অ্যাপের এই অংশটি লোড করা যায়নি।';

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
    return 'স্ট্রিক: $days';
  }

  @override
  String get streakInactiveHint => 'আজ এখনও পূরণ হয়নি';

  @override
  String progressLabel(String percent) {
    return '$percent সম্পন্ন';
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
  String get galleryPrimary => 'মনোযোগ শুরু করুন';

  @override
  String get gallerySecondary => 'লক্ষ্য সম্পাদনা';

  @override
  String get galleryText => 'এখন নয়';

  @override
  String get galleryDestructive => 'লক্ষ্য মুছে ফেলুন';

  @override
  String get galleryLoadingButton => 'সংরক্ষণ হচ্ছে';

  @override
  String get galleryDisabled => 'নিষ্ক্রিয়';

  @override
  String get galleryCardTitle => 'বই পড়া';

  @override
  String get galleryCardBody => 'প্রতিদিন ২০ মিনিট';

  @override
  String get galleryOpenSheet => 'নিচের শিট খুলুন';

  @override
  String get gallerySheetTitle => 'এই লক্ষ্যটি মুছে ফেলবেন?';

  @override
  String get gallerySheetBody =>
      'আপনার স্ট্রিকের ইতিহাস থেকে যাবে। যেকোনো সময় নতুন লক্ষ্য ঠিক করতে পারবেন।';

  @override
  String get gallerySampleLong =>
      'প্রতিদিনের ছোট ছোট পদক্ষেপ মিলেই বড় পরিবর্তন আসে। যেদিন ধীর মনে হয়, সেদিনও চালিয়ে যান, কারণ নিয়মিত উপস্থিত থাকাই অভ্যাস গড়ে তোলে।';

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

    return '$totalStringটির মধ্যে $doneStringটি সম্পন্ন';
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
  String get goalMarkDone => 'সম্পন্ন করুন';

  @override
  String get goalUndo => 'ফিরিয়ে নিন';

  @override
  String get goalDoneLabel => 'সম্পন্ন';

  @override
  String get goalPendingLabel => 'এখনও বাকি';

  @override
  String get addGoal => 'লক্ষ্য যোগ করুন';

  @override
  String get archivedGoalsTitle => 'আর্কাইভ করা লক্ষ্য';

  @override
  String get todayNothingTitle => 'আজ কোনো লক্ষ্য নেই';

  @override
  String get todayNothingMessage =>
      'বিশ্রাম নিন। পরের নির্ধারিত দিনে লক্ষ্যগুলো আবার আসবে।';

  @override
  String todayNextOn(String day) {
    return 'পরের দিন: $day';
  }

  @override
  String get todayAllDoneTitle => 'আজকের সব লক্ষ্য পূরণ!';

  @override
  String get todayAllDoneMessage => 'আপনি লেগে ছিলেন। কাল আবার দেখা হবে।';

  @override
  String get editorNewTitle => 'নতুন লক্ষ্য';

  @override
  String get editorEditTitle => 'লক্ষ্য সম্পাদনা';

  @override
  String get editorSave => 'সংরক্ষণ করুন';

  @override
  String get editorPresets => 'যেখান থেকে শুরু';

  @override
  String get presetRead => 'বই পড়া';

  @override
  String get presetLanguage => 'ভাষা শেখা';

  @override
  String get presetExercise => 'ব্যায়াম';

  @override
  String get presetStudy => 'পড়াশোনা';

  @override
  String get fieldTitle => 'লক্ষ্য';

  @override
  String get fieldTitleHint => 'যেমন: বই পড়া';

  @override
  String get fieldIcon => 'আইকন';

  @override
  String get fieldColor => 'রং';

  @override
  String get fieldMinutes => 'দৈনিক লক্ষ্য';

  @override
  String get fieldDays => 'যেসব দিনে';

  @override
  String get minutesCustom => 'নিজে লিখুন';

  @override
  String get minutesCustomLabel => 'মিনিট';

  @override
  String get errorTitleEmpty => 'লক্ষ্যের একটি নাম দিন।';

  @override
  String errorTitleTooLong(int max) {
    final intl.NumberFormat maxNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String maxString = maxNumberFormat.format(max);

    return '$maxStringটি অক্ষরের মধ্যে লিখুন।';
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

    return '$minString থেকে $maxString মিনিটের মধ্যে বেছে নিন।';
  }

  @override
  String get errorNoDays => 'অন্তত একটি দিন বেছে নিন।';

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
  String get discardTitle => 'পরিবর্তনগুলো বাদ দেবেন?';

  @override
  String get discardBody => 'এই লক্ষ্যে করা পরিবর্তনগুলো সংরক্ষণ হবে না।';

  @override
  String get discardConfirm => 'বাদ দিন';

  @override
  String get keepEditing => 'সম্পাদনা চালিয়ে যান';

  @override
  String get selectedLabel => 'নির্বাচিত';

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
  String get colorSage => 'সেজ';

  @override
  String get colorTeal => 'টিল';

  @override
  String get colorSky => 'আকাশি';

  @override
  String get colorSlate => 'স্লেট';

  @override
  String get detailsLastSevenDays => 'গত ৭ দিন';

  @override
  String get detailsRepeat => 'যেসব দিনে';

  @override
  String get everyDay => 'প্রতিদিন';

  @override
  String get goalArchive => 'আর্কাইভ করুন';

  @override
  String get goalRestore => 'ফিরিয়ে আনুন';

  @override
  String get goalDelete => 'লক্ষ্য মুছে ফেলুন';

  @override
  String get goalEdit => 'সম্পাদনা';

  @override
  String get deleteGoalTitle => 'এই লক্ষ্যটি মুছে ফেলবেন?';

  @override
  String get deleteGoalBody =>
      'এটি আপনার তালিকা থেকে সরে যাবে। ইতিহাস থেকে যাবে, তাই আপনার স্ট্রিক ঠিক থাকবে।';

  @override
  String get goalArchivedNotice => 'লক্ষ্য আর্কাইভ করা হয়েছে';

  @override
  String get goalRestoredNotice => 'লক্ষ্য ফিরিয়ে আনা হয়েছে';

  @override
  String get goalDeletedNotice => 'লক্ষ্য মুছে ফেলা হয়েছে';

  @override
  String get archivedEmptyTitle => 'কোনো আর্কাইভ করা লক্ষ্য নেই';

  @override
  String get archivedEmptyMessage =>
      'আর্কাইভ করা লক্ষ্যগুলো এখানে থাকে। যেকোনো সময় ফিরিয়ে আনতে পারবেন।';

  @override
  String get archivedBadge => 'আর্কাইভ করা';

  @override
  String get statusCompleted => 'সম্পন্ন';

  @override
  String get statusMissed => 'বাদ পড়েছে';

  @override
  String get statusPending => 'এখনও বাকি';

  @override
  String get statusRestDay => 'বিশ্রামের দিন';

  @override
  String get statusBeforeStart => 'শুরুর আগে';

  @override
  String get statusNoRecord => 'কোনো রেকর্ড নেই';

  @override
  String dayStatusLabel(String day, String status) {
    return '$day: $status';
  }

  @override
  String repeatsOn(String days) {
    return 'যেসব দিনে: $days';
  }

  @override
  String get errorSessionActive => 'আগে ফোকাস সেশনটি শেষ করুন।';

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
  String get focusPause => 'বিরতি';

  @override
  String get focusResume => 'আবার শুরু';

  @override
  String get focusEnd => 'সেশন শেষ করুন';

  @override
  String get focusPaused => 'বিরতিতে আছে';

  @override
  String get focusEndTitle => 'সেশনটি শেষ করবেন?';

  @override
  String get focusEndBody => 'এ পর্যন্ত ফোকাস করা সময় সংরক্ষিত থাকবে।';

  @override
  String get focusKeepGoing => 'চালিয়ে যান';

  @override
  String get focusCompleteTitle => 'লক্ষ্য পূরণ হয়েছে!';

  @override
  String get focusCompleteBody => 'আজও আপনি লেগে ছিলেন।';

  @override
  String get focusDone => 'ঠিক আছে';

  @override
  String get focusEndedTitle => 'সেশন শেষ';

  @override
  String get focusEndedBody => 'আপনার ফোকাস করা সময় সংরক্ষিত হয়েছে।';

  @override
  String focusForDay(String day) {
    return '$day-এর জন্য গণনা হবে';
  }

  @override
  String get focusClose => 'বন্ধ করুন';

  @override
  String get goalStart => 'শুরু করুন';

  @override
  String get goalContinue => 'চালিয়ে যান';

  @override
  String get goalBackToSession => 'সেশনে ফিরুন';

  @override
  String get conflictTitle => 'একটি সেশন আগে থেকেই চলছে';

  @override
  String conflictBody(String goal) {
    return '“$goal” চলছে। সেখানে ফিরে যান, অথবা সেটি শেষ করে এটি শুরু করুন।';
  }

  @override
  String get conflictReturn => 'সেখানে ফিরে যান';

  @override
  String get conflictEndAndStart => 'সেটি শেষ করে এটি শুরু করুন';

  @override
  String miniBarOpen(String goal) {
    return 'ফোকাস সেশন খুলুন: $goal';
  }

  @override
  String get notifChannelName => 'ফোকাস টাইমার';

  @override
  String get notifChannelDescription => 'ফোকাস সেশন লক্ষ্যে পৌঁছালে জানায়।';

  @override
  String notifFocusDoneTitle(String goal) {
    return 'ফোকাস সম্পন্ন: $goal';
  }

  @override
  String get notifFocusDoneBody => 'আজকের লক্ষ্য পূরণ হয়েছে। দারুণ!';

  @override
  String get permTitle => 'সময় শেষ হলে জানাব?';

  @override
  String get permBody =>
      'সেশন লক্ষ্যে পৌঁছালে একটি নোটিফিকেশন পাঠাব, অ্যাপ বন্ধ থাকলেও। নোটিফিকেশন ছাড়াও টাইমার চলবে।';

  @override
  String get permAllow => 'নোটিফিকেশন চালু করুন';

  @override
  String get permNotNow => 'এখন না';

  @override
  String get settingsPreciseAlerts => 'সঠিক সময়ে সতর্কবার্তা';

  @override
  String get settingsPreciseAlertsBody =>
      'সতর্কবার্তা কয়েক মিনিট দেরিতে আসতে পারে। নির্ভুল অ্যালার্মের অনুমতি দিতে ট্যাপ করুন।';
}
