import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en'),
  ];

  /// In-app title. The launcher name is set separately; see CLAUDE.md.
  ///
  /// In en, this message translates to:
  /// **'Lege Thako'**
  String get appTitle;

  /// No description provided for @navToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get navToday;

  /// No description provided for @navStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get navStreak;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @todayEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here? Then who do I nag?'**
  String get todayEmptyTitle;

  /// No description provided for @todayEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Pick one thing to do every day. I\'ll keep reminding you until it\'s done.'**
  String get todayEmptyMessage;

  /// No description provided for @streakEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your streak starts here'**
  String get streakEmptyTitle;

  /// No description provided for @streakEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Finish today\'s goal and day one starts counting.'**
  String get streakEmptyMessage;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageBangla.
  ///
  /// In en, this message translates to:
  /// **'বাংলা'**
  String get languageBangla;

  /// No description provided for @settingsOpenGallery.
  ///
  /// In en, this message translates to:
  /// **'Widget gallery'**
  String get settingsOpenGallery;

  /// No description provided for @settingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your setting. It applies until you close the app.'**
  String get settingsSaveFailed;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get actionRetry;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get actionContinue;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorTitle;

  /// No description provided for @errorStorage.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t read or save your data on this phone.'**
  String get errorStorage;

  /// No description provided for @errorValidation.
  ///
  /// In en, this message translates to:
  /// **'Please check what you entered.'**
  String get errorValidation;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'This goal isn\'t available any more.'**
  String get errorNotFound;

  /// No description provided for @errorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'An unexpected problem came up. Please try again.'**
  String get errorUnexpected;

  /// No description provided for @fatalErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'This part of the app couldn\'t load.'**
  String get fatalErrorMessage;

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No days yet} =1{1 day} other{{count} days}}'**
  String streakDays(int count);

  /// No description provided for @streakBadgeLabel.
  ///
  /// In en, this message translates to:
  /// **'Streak: {days}'**
  String streakBadgeLabel(String days);

  /// No description provided for @streakInactiveHint.
  ///
  /// In en, this message translates to:
  /// **'Not completed today'**
  String get streakInactiveHint;

  /// No description provided for @progressLabel.
  ///
  /// In en, this message translates to:
  /// **'{percent} complete'**
  String progressLabel(String percent);

  /// No description provided for @galleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Widget gallery'**
  String get galleryTitle;

  /// No description provided for @galleryDarkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get galleryDarkMode;

  /// No description provided for @galleryBangla.
  ///
  /// In en, this message translates to:
  /// **'বাংলা'**
  String get galleryBangla;

  /// No description provided for @galleryLargeText.
  ///
  /// In en, this message translates to:
  /// **'200% text'**
  String get galleryLargeText;

  /// No description provided for @galleryButtons.
  ///
  /// In en, this message translates to:
  /// **'Buttons'**
  String get galleryButtons;

  /// No description provided for @galleryCards.
  ///
  /// In en, this message translates to:
  /// **'Cards'**
  String get galleryCards;

  /// No description provided for @galleryProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress ring'**
  String get galleryProgress;

  /// No description provided for @galleryStreak.
  ///
  /// In en, this message translates to:
  /// **'Streak badge'**
  String get galleryStreak;

  /// No description provided for @galleryStates.
  ///
  /// In en, this message translates to:
  /// **'Screen states'**
  String get galleryStates;

  /// No description provided for @galleryTypography.
  ///
  /// In en, this message translates to:
  /// **'Typography'**
  String get galleryTypography;

  /// No description provided for @gallerySheet.
  ///
  /// In en, this message translates to:
  /// **'Bottom sheet'**
  String get gallerySheet;

  /// No description provided for @galleryPrimary.
  ///
  /// In en, this message translates to:
  /// **'Start focus'**
  String get galleryPrimary;

  /// No description provided for @gallerySecondary.
  ///
  /// In en, this message translates to:
  /// **'Edit goal'**
  String get gallerySecondary;

  /// No description provided for @galleryText.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get galleryText;

  /// No description provided for @galleryDestructive.
  ///
  /// In en, this message translates to:
  /// **'Delete goal'**
  String get galleryDestructive;

  /// No description provided for @galleryLoadingButton.
  ///
  /// In en, this message translates to:
  /// **'Saving'**
  String get galleryLoadingButton;

  /// No description provided for @galleryDisabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get galleryDisabled;

  /// No description provided for @galleryCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Read a book'**
  String get galleryCardTitle;

  /// No description provided for @galleryCardBody.
  ///
  /// In en, this message translates to:
  /// **'20 minutes a day'**
  String get galleryCardBody;

  /// No description provided for @galleryOpenSheet.
  ///
  /// In en, this message translates to:
  /// **'Open bottom sheet'**
  String get galleryOpenSheet;

  /// No description provided for @gallerySheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this goal?'**
  String get gallerySheetTitle;

  /// No description provided for @gallerySheetBody.
  ///
  /// In en, this message translates to:
  /// **'Your streak history stays. You can set a new goal any time.'**
  String get gallerySheetBody;

  /// No description provided for @gallerySampleLong.
  ///
  /// In en, this message translates to:
  /// **'Small steps every day add up. Keep going, even on the days it feels slow, because showing up is what builds the habit.'**
  String get gallerySampleLong;

  /// Intentionally Bangla in every locale: stands in for Bangla goal titles shown inside the English UI.
  ///
  /// In en, this message translates to:
  /// **'ক্ষ্ম স্ত্র ন্ত্র ঙ্ক্ষ র্ক্স শ্রী দ্ধি ক্তৃ ষ্ণু হৃদয় রূপ কৃতজ্ঞ উজ্জ্বল স্বপ্ন'**
  String get gallerySampleConjuncts;

  /// No description provided for @todaySummary.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} done'**
  String todaySummary(int done, int total);

  /// No description provided for @goalMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 min} other{{count} min}}'**
  String goalMinutes(int count);

  /// No description provided for @goalMarkDone.
  ///
  /// In en, this message translates to:
  /// **'I did it'**
  String get goalMarkDone;

  /// No description provided for @goalUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get goalUndo;

  /// No description provided for @goalDoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get goalDoneLabel;

  /// No description provided for @goalPendingLabel.
  ///
  /// In en, this message translates to:
  /// **'Not done yet'**
  String get goalPendingLabel;

  /// No description provided for @addGoal.
  ///
  /// In en, this message translates to:
  /// **'Add goal'**
  String get addGoal;

  /// No description provided for @archivedGoalsTitle.
  ///
  /// In en, this message translates to:
  /// **'Archived goals'**
  String get archivedGoalsTitle;

  /// No description provided for @todayNothingTitle.
  ///
  /// In en, this message translates to:
  /// **'Day off'**
  String get todayNothingTitle;

  /// No description provided for @todayNothingMessage.
  ///
  /// In en, this message translates to:
  /// **'Nothing scheduled today. Rest up, I\'ll be back next time.'**
  String get todayNothingMessage;

  /// No description provided for @todayNextOn.
  ///
  /// In en, this message translates to:
  /// **'Next: {day}'**
  String todayNextOn(String day);

  /// No description provided for @todayAllDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'All done for today'**
  String get todayAllDoneTitle;

  /// No description provided for @todayAllDoneMessage.
  ///
  /// In en, this message translates to:
  /// **'I\'ll leave you alone today. Back tomorrow.'**
  String get todayAllDoneMessage;

  /// No description provided for @editorNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New goal'**
  String get editorNewTitle;

  /// No description provided for @editorEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit goal'**
  String get editorEditTitle;

  /// No description provided for @editorSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get editorSave;

  /// No description provided for @editorPresets.
  ///
  /// In en, this message translates to:
  /// **'Start from'**
  String get editorPresets;

  /// No description provided for @presetRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get presetRead;

  /// No description provided for @presetLanguage.
  ///
  /// In en, this message translates to:
  /// **'Learn a language'**
  String get presetLanguage;

  /// No description provided for @presetExercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get presetExercise;

  /// No description provided for @presetStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get presetStudy;

  /// No description provided for @fieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get fieldTitle;

  /// No description provided for @fieldTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Read a book'**
  String get fieldTitleHint;

  /// No description provided for @fieldIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get fieldIcon;

  /// No description provided for @fieldColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get fieldColor;

  /// No description provided for @fieldMinutes.
  ///
  /// In en, this message translates to:
  /// **'Daily target'**
  String get fieldMinutes;

  /// No description provided for @fieldDays.
  ///
  /// In en, this message translates to:
  /// **'Repeat on'**
  String get fieldDays;

  /// No description provided for @minutesCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get minutesCustom;

  /// No description provided for @minutesCustomLabel.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutesCustomLabel;

  /// No description provided for @errorTitleEmpty.
  ///
  /// In en, this message translates to:
  /// **'Give your goal a name.'**
  String get errorTitleEmpty;

  /// No description provided for @errorTitleTooLong.
  ///
  /// In en, this message translates to:
  /// **'Use {max} characters or fewer.'**
  String errorTitleTooLong(int max);

  /// No description provided for @errorMinutesRange.
  ///
  /// In en, this message translates to:
  /// **'Choose between {min} and {max} minutes.'**
  String errorMinutesRange(int min, int max);

  /// No description provided for @errorNoDays.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one day.'**
  String get errorNoDays;

  /// No description provided for @titleCounter.
  ///
  /// In en, this message translates to:
  /// **'{count}/{max}'**
  String titleCounter(int count, int max);

  /// No description provided for @discardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get discardTitle;

  /// No description provided for @discardBody.
  ///
  /// In en, this message translates to:
  /// **'Your edits to this goal won\'t be saved.'**
  String get discardBody;

  /// No description provided for @discardConfirm.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discardConfirm;

  /// No description provided for @keepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get keepEditing;

  /// No description provided for @selectedLabel.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selectedLabel;

  /// No description provided for @iconBook.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get iconBook;

  /// No description provided for @iconLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get iconLanguage;

  /// No description provided for @iconExercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get iconExercise;

  /// No description provided for @iconStudy.
  ///
  /// In en, this message translates to:
  /// **'Study'**
  String get iconStudy;

  /// No description provided for @iconMeditate.
  ///
  /// In en, this message translates to:
  /// **'Meditate'**
  String get iconMeditate;

  /// No description provided for @iconWater.
  ///
  /// In en, this message translates to:
  /// **'Water'**
  String get iconWater;

  /// No description provided for @iconMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get iconMusic;

  /// No description provided for @iconCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get iconCode;

  /// No description provided for @iconWrite.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get iconWrite;

  /// No description provided for @iconWalk.
  ///
  /// In en, this message translates to:
  /// **'Walk'**
  String get iconWalk;

  /// No description provided for @iconArt.
  ///
  /// In en, this message translates to:
  /// **'Art'**
  String get iconArt;

  /// No description provided for @iconSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get iconSleep;

  /// No description provided for @colorTerracotta.
  ///
  /// In en, this message translates to:
  /// **'Terracotta'**
  String get colorTerracotta;

  /// No description provided for @colorHoney.
  ///
  /// In en, this message translates to:
  /// **'Honey'**
  String get colorHoney;

  /// No description provided for @colorSage.
  ///
  /// In en, this message translates to:
  /// **'Sage'**
  String get colorSage;

  /// No description provided for @colorTeal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get colorTeal;

  /// No description provided for @colorSky.
  ///
  /// In en, this message translates to:
  /// **'Sky'**
  String get colorSky;

  /// No description provided for @colorSlate.
  ///
  /// In en, this message translates to:
  /// **'Slate'**
  String get colorSlate;

  /// No description provided for @detailsLastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get detailsLastSevenDays;

  /// No description provided for @detailsRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeats'**
  String get detailsRepeat;

  /// No description provided for @everyDay.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get everyDay;

  /// No description provided for @goalArchive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get goalArchive;

  /// No description provided for @goalRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get goalRestore;

  /// No description provided for @goalDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete goal'**
  String get goalDelete;

  /// No description provided for @goalEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get goalEdit;

  /// No description provided for @deleteGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this goal?'**
  String get deleteGoalTitle;

  /// No description provided for @deleteGoalBody.
  ///
  /// In en, this message translates to:
  /// **'It disappears from your lists. Its history stays, so your streak stays accurate.'**
  String get deleteGoalBody;

  /// No description provided for @goalArchivedNotice.
  ///
  /// In en, this message translates to:
  /// **'Goal archived'**
  String get goalArchivedNotice;

  /// No description provided for @goalRestoredNotice.
  ///
  /// In en, this message translates to:
  /// **'Goal restored'**
  String get goalRestoredNotice;

  /// No description provided for @goalDeletedNotice.
  ///
  /// In en, this message translates to:
  /// **'Goal deleted'**
  String get goalDeletedNotice;

  /// No description provided for @archivedEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No archived goals'**
  String get archivedEmptyTitle;

  /// No description provided for @archivedEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Goals you archive rest here. Restore one any time.'**
  String get archivedEmptyMessage;

  /// No description provided for @archivedBadge.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedBadge;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get statusCompleted;

  /// No description provided for @statusMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get statusMissed;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Not done yet'**
  String get statusPending;

  /// No description provided for @statusRestDay.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get statusRestDay;

  /// No description provided for @statusBeforeStart.
  ///
  /// In en, this message translates to:
  /// **'Before start'**
  String get statusBeforeStart;

  /// No description provided for @statusNoRecord.
  ///
  /// In en, this message translates to:
  /// **'No record'**
  String get statusNoRecord;

  /// No description provided for @dayStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'{day}: {status}'**
  String dayStatusLabel(String day, String status);

  /// No description provided for @repeatsOn.
  ///
  /// In en, this message translates to:
  /// **'Repeats: {days}'**
  String repeatsOn(String days);

  /// No description provided for @errorSessionActive.
  ///
  /// In en, this message translates to:
  /// **'Finish or end the focus session first.'**
  String get errorSessionActive;

  /// No description provided for @focusTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =0{Less than a minute left} =1{1 minute left} other{{minutes} minutes left}}'**
  String focusTimeLeft(int minutes);

  /// No description provided for @focusPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get focusPause;

  /// No description provided for @focusResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get focusResume;

  /// No description provided for @focusEnd.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get focusEnd;

  /// No description provided for @focusPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get focusPaused;

  /// No description provided for @focusEndTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop here for today?'**
  String get focusEndTitle;

  /// No description provided for @focusEndBody.
  ///
  /// In en, this message translates to:
  /// **'The time you\'ve put in still counts.'**
  String get focusEndBody;

  /// No description provided for @focusKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get focusKeepGoing;

  /// No description provided for @focusCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Goal reached!'**
  String get focusCompleteTitle;

  /// No description provided for @focusCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'You stuck with it today. Nap time for me.'**
  String get focusCompleteBody;

  /// No description provided for @focusDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get focusDone;

  /// No description provided for @focusEndedTitle.
  ///
  /// In en, this message translates to:
  /// **'Stopped for now'**
  String get focusEndedTitle;

  /// No description provided for @focusEndedBody.
  ///
  /// In en, this message translates to:
  /// **'What you did is counted.'**
  String get focusEndedBody;

  /// No description provided for @focusForDay.
  ///
  /// In en, this message translates to:
  /// **'Counts toward {day}'**
  String focusForDay(String day);

  /// No description provided for @focusClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get focusClose;

  /// No description provided for @goalStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get goalStart;

  /// No description provided for @goalContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get goalContinue;

  /// No description provided for @goalBackToSession.
  ///
  /// In en, this message translates to:
  /// **'Back to session'**
  String get goalBackToSession;

  /// No description provided for @conflictTitle.
  ///
  /// In en, this message translates to:
  /// **'A session is already running'**
  String get conflictTitle;

  /// No description provided for @conflictBody.
  ///
  /// In en, this message translates to:
  /// **'“{goal}” is in progress. Go back to it, or end it and start this one.'**
  String conflictBody(String goal);

  /// No description provided for @conflictReturn.
  ///
  /// In en, this message translates to:
  /// **'Go back to it'**
  String get conflictReturn;

  /// No description provided for @conflictEndAndStart.
  ///
  /// In en, this message translates to:
  /// **'End it and start this'**
  String get conflictEndAndStart;

  /// No description provided for @miniBarOpen.
  ///
  /// In en, this message translates to:
  /// **'Open focus session: {goal}'**
  String miniBarOpen(String goal);

  /// No description provided for @notifChannelName.
  ///
  /// In en, this message translates to:
  /// **'Focus timer'**
  String get notifChannelName;

  /// No description provided for @notifChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Tells you when a focus session reaches its target.'**
  String get notifChannelDescription;

  /// No description provided for @notifFocusDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Done: {goal}'**
  String notifFocusDoneTitle(String goal);

  /// No description provided for @notifFocusDoneBody.
  ///
  /// In en, this message translates to:
  /// **'That\'s today\'s done. I\'ll be quiet now.'**
  String get notifFocusDoneBody;

  /// No description provided for @permTitle.
  ///
  /// In en, this message translates to:
  /// **'Get a heads-up when time\'s up?'**
  String get permTitle;

  /// No description provided for @permBody.
  ///
  /// In en, this message translates to:
  /// **'I\'ll send one notification when your session reaches its target, even if the app is closed. The timer works either way.'**
  String get permBody;

  /// No description provided for @permAllow.
  ///
  /// In en, this message translates to:
  /// **'Yes, tell me'**
  String get permAllow;

  /// No description provided for @permNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get permNotNow;

  /// No description provided for @settingsPreciseAlerts.
  ///
  /// In en, this message translates to:
  /// **'Precise end alerts'**
  String get settingsPreciseAlerts;

  /// No description provided for @settingsPreciseAlertsBody.
  ///
  /// In en, this message translates to:
  /// **'Alerts may arrive a few minutes late. Tap to allow exact alarms.'**
  String get settingsPreciseAlertsBody;

  /// No description provided for @kakuNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not started yet? I\'m right here, waiting.'**
  String get kakuNotStarted;

  /// No description provided for @kakuStarted.
  ///
  /// In en, this message translates to:
  /// **'You\'ve started. Now finish it.'**
  String get kakuStarted;

  /// No description provided for @kakuRunning.
  ///
  /// In en, this message translates to:
  /// **'It\'s running. I\'m keeping watch.'**
  String get kakuRunning;

  /// Kaku the crow's one-word call on the empty Today screen.
  ///
  /// In en, this message translates to:
  /// **'Caw?'**
  String get kakuEmpty;

  /// No description provided for @kakuFocus.
  ///
  /// In en, this message translates to:
  /// **'I\'ll sit quietly. You get on with it.'**
  String get kakuFocus;

  /// No description provided for @kakuPaused.
  ///
  /// In en, this message translates to:
  /// **'Taking a break? Not too long, mind.'**
  String get kakuPaused;

  /// No description provided for @galleryKaku.
  ///
  /// In en, this message translates to:
  /// **'Kaku'**
  String get galleryKaku;

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Kaku\'s nudges'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Kaku reminds you while a goal is unfinished.'**
  String get reminderChannelDescription;

  /// Placeholder title until Kaku's reminder lines are approved.
  ///
  /// In en, this message translates to:
  /// **'Caw! {goal} is still waiting.'**
  String reminderInterimTitle(String goal);

  /// No description provided for @reminderBody.
  ///
  /// In en, this message translates to:
  /// **'{goal} · {minutes} min left'**
  String reminderBody(String goal, int minutes);

  /// No description provided for @reminderBodyPaused.
  ///
  /// In en, this message translates to:
  /// **'{goal} · paused, {minutes} min left'**
  String reminderBodyPaused(String goal, int minutes);

  /// No description provided for @reminderOthers.
  ///
  /// In en, this message translates to:
  /// **'Also waiting: {names}'**
  String reminderOthers(String names);

  /// No description provided for @reminderActionStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get reminderActionStart;

  /// No description provided for @reminderActionSnooze.
  ///
  /// In en, this message translates to:
  /// **'In 15 min'**
  String get reminderActionSnooze;

  /// No description provided for @reminderActionMute.
  ///
  /// In en, this message translates to:
  /// **'Not today'**
  String get reminderActionMute;

  /// No description provided for @reminderTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Caw! Just a test.'**
  String get reminderTestTitle;

  /// No description provided for @reminderTestBody.
  ///
  /// In en, this message translates to:
  /// **'This is how I\'ll remind you. Try the buttons.'**
  String get reminderTestBody;

  /// No description provided for @reminderSection.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminderSection;

  /// No description provided for @reminderSwitch.
  ///
  /// In en, this message translates to:
  /// **'Remind me'**
  String get reminderSwitch;

  /// No description provided for @reminderSwitchBody.
  ///
  /// In en, this message translates to:
  /// **'Kaku keeps at it until it\'s done.'**
  String get reminderSwitchBody;

  /// No description provided for @reminderStartTime.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get reminderStartTime;

  /// No description provided for @reminderIntensityLabel.
  ///
  /// In en, this message translates to:
  /// **'How often'**
  String get reminderIntensityLabel;

  /// No description provided for @intensityGentle.
  ///
  /// In en, this message translates to:
  /// **'Gentle'**
  String get intensityGentle;

  /// No description provided for @intensityGentleBody.
  ///
  /// In en, this message translates to:
  /// **'Every 2 hours'**
  String get intensityGentleBody;

  /// No description provided for @intensityNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get intensityNormal;

  /// No description provided for @intensityNormalBody.
  ///
  /// In en, this message translates to:
  /// **'Every 45 minutes'**
  String get intensityNormalBody;

  /// No description provided for @intensityCrazy.
  ///
  /// In en, this message translates to:
  /// **'Crazy'**
  String get intensityCrazy;

  /// No description provided for @intensityCrazyBody.
  ///
  /// In en, this message translates to:
  /// **'Every 10 minutes'**
  String get intensityCrazyBody;

  /// No description provided for @reminderMasterOff.
  ///
  /// In en, this message translates to:
  /// **'Reminders are off in Settings.'**
  String get reminderMasterOff;

  /// No description provided for @crazyTitle.
  ///
  /// In en, this message translates to:
  /// **'Every 10 minutes?'**
  String get crazyTitle;

  /// No description provided for @crazyBody.
  ///
  /// In en, this message translates to:
  /// **'Until it\'s done, I\'ll caw every 10 minutes. Like this:'**
  String get crazyBody;

  /// No description provided for @crazyDelayNote.
  ///
  /// In en, this message translates to:
  /// **'While the phone sleeps, a 10-minute caw can come 30–60 minutes late. Precise alerts keep it closer.'**
  String get crazyDelayNote;

  /// No description provided for @crazyAllowPrecise.
  ///
  /// In en, this message translates to:
  /// **'Turn on precise alerts'**
  String get crazyAllowPrecise;

  /// No description provided for @crazyContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue without'**
  String get crazyContinue;

  /// No description provided for @crazyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Yes, Crazy it is'**
  String get crazyConfirm;

  /// No description provided for @crazyCancel.
  ///
  /// In en, this message translates to:
  /// **'Never mind'**
  String get crazyCancel;

  /// No description provided for @settingsReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get settingsReminders;

  /// No description provided for @settingsRemindersMaster.
  ///
  /// In en, this message translates to:
  /// **'Kaku\'s reminders'**
  String get settingsRemindersMaster;

  /// No description provided for @settingsRemindersMasterBody.
  ///
  /// In en, this message translates to:
  /// **'For every goal with reminders on.'**
  String get settingsRemindersMasterBody;

  /// No description provided for @settingsQuietHours.
  ///
  /// In en, this message translates to:
  /// **'Quiet hours'**
  String get settingsQuietHours;

  /// No description provided for @settingsQuietBody.
  ///
  /// In en, this message translates to:
  /// **'No reminders from {from} to {to}.'**
  String settingsQuietBody(String from, String to);

  /// No description provided for @settingsQuietFrom.
  ///
  /// In en, this message translates to:
  /// **'Quiet from'**
  String get settingsQuietFrom;

  /// No description provided for @settingsQuietTo.
  ///
  /// In en, this message translates to:
  /// **'Quiet until'**
  String get settingsQuietTo;

  /// No description provided for @settingsQuietSame.
  ///
  /// In en, this message translates to:
  /// **'Start and end can\'t be the same time.'**
  String get settingsQuietSame;

  /// No description provided for @settingsNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get settingsNotifications;

  /// No description provided for @settingsNotificationsOn.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get settingsNotificationsOn;

  /// No description provided for @settingsNotificationsOff.
  ///
  /// In en, this message translates to:
  /// **'Off: I can\'t remind you.'**
  String get settingsNotificationsOff;

  /// No description provided for @settingsOpenSystem.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get settingsOpenSystem;

  /// No description provided for @settingsBattery.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get settingsBattery;

  /// No description provided for @settingsBatteryRestricted.
  ///
  /// In en, this message translates to:
  /// **'Battery saver may delay reminders.'**
  String get settingsBatteryRestricted;

  /// No description provided for @settingsBatteryOk.
  ///
  /// In en, this message translates to:
  /// **'Not restricted'**
  String get settingsBatteryOk;

  /// No description provided for @settingsTestReminder.
  ///
  /// In en, this message translates to:
  /// **'Send a test reminder'**
  String get settingsTestReminder;

  /// No description provided for @settingsTestSent.
  ///
  /// In en, this message translates to:
  /// **'Sent. Check your notifications.'**
  String get settingsTestSent;

  /// No description provided for @settingsBatteryHelp.
  ///
  /// In en, this message translates to:
  /// **'Reminders late or missing?'**
  String get settingsBatteryHelp;

  /// No description provided for @remindersDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off, so I\'m quiet.'**
  String get remindersDeniedTitle;

  /// No description provided for @remindersDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Turn them on in system settings and I\'ll start reminding you again.'**
  String get remindersDeniedBody;

  /// No description provided for @batteryTitle.
  ///
  /// In en, this message translates to:
  /// **'Battery help'**
  String get batteryTitle;

  /// No description provided for @batteryIntro.
  ///
  /// In en, this message translates to:
  /// **'Some phones put apps to sleep to save battery. Then reminders come late, or not at all. Here\'s how to keep me awake.'**
  String get batteryIntro;

  /// No description provided for @batteryYourPhone.
  ///
  /// In en, this message translates to:
  /// **'Your phone: {brand}'**
  String batteryYourPhone(String brand);

  /// No description provided for @batteryEveryPhone.
  ///
  /// In en, this message translates to:
  /// **'Every phone'**
  String get batteryEveryPhone;

  /// System menu names stay as most phones show them.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → {app} → Battery → Unrestricted.'**
  String batteryEveryPhoneSteps(String app);

  /// {app} is the app's name as the phone's settings show it.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → Background usage limits: take {app} out of “Sleeping apps” and “Deep sleeping apps”.'**
  String batterySamsungSteps(String app);

  /// {app} is the app's name as the phone's settings show it.
  ///
  /// In en, this message translates to:
  /// **'Settings → Apps → Manage apps → {app}: turn on Autostart, and set Battery saver to “No restrictions”.'**
  String batteryXiaomiSteps(String app);

  /// {app} is the app's name as the phone's settings show it.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → App battery management → {app}: allow background activity and auto launch.'**
  String batteryOppoSteps(String app);

  /// {app} is the app's name as the phone's settings show it.
  ///
  /// In en, this message translates to:
  /// **'Settings → Battery → Background power consumption → {app}: allow. Also turn on Autostart in i Manager.'**
  String batteryVivoSteps(String app);

  /// No description provided for @batteryOpenApp.
  ///
  /// In en, this message translates to:
  /// **'Open the app\'s battery settings'**
  String get batteryOpenApp;

  /// No description provided for @batteryOpenVendor.
  ///
  /// In en, this message translates to:
  /// **'Open the phone\'s background settings'**
  String get batteryOpenVendor;

  /// No description provided for @batteryOpenedFallback.
  ///
  /// In en, this message translates to:
  /// **'That page didn\'t open, so here are the app\'s settings.'**
  String get batteryOpenedFallback;

  /// No description provided for @goalMarkedDone.
  ///
  /// In en, this message translates to:
  /// **'{goal}: done.'**
  String goalMarkedDone(String goal);

  /// No description provided for @clockDayPart.
  ///
  /// In en, this message translates to:
  /// **'{part, select, dawn{early morning} morning{morning} noon{noon} afternoon{afternoon} evening{evening} other{night}}'**
  String clockDayPart(String part);

  /// No description provided for @settingsOnTime.
  ///
  /// In en, this message translates to:
  /// **'Reminders on time'**
  String get settingsOnTime;

  /// No description provided for @settingsOnTimeOk.
  ///
  /// In en, this message translates to:
  /// **'Nothing on your phone is holding them back.'**
  String get settingsOnTimeOk;

  /// No description provided for @settingsOnTimeCheck.
  ///
  /// In en, this message translates to:
  /// **'Your phone may hold reminders back. One look below fixes it.'**
  String get settingsOnTimeCheck;

  /// No description provided for @settingsBatteryLimited.
  ///
  /// In en, this message translates to:
  /// **'Restricted: may delay reminders'**
  String get settingsBatteryLimited;

  /// No description provided for @settingsExact.
  ///
  /// In en, this message translates to:
  /// **'Exact timing'**
  String get settingsExact;

  /// No description provided for @settingsExactOn.
  ///
  /// In en, this message translates to:
  /// **'On, for the timer and reminders'**
  String get settingsExactOn;

  /// No description provided for @settingsExactOff.
  ///
  /// In en, this message translates to:
  /// **'Off: may be a few minutes late'**
  String get settingsExactOff;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['bn', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
