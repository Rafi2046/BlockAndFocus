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
}
