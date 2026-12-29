# Bangla strings

Every user-facing Bangla string, from `lib/core/l10n/arb/app_bn.arb`, next to its English. Edit the ARB files, not this export; regenerate it with the script in the Phase 4 plan if needed.

179 strings. Exported from commit HEAD after the design pass.

## Automated checks

- "শুরুরি": not found anywhere in the repo (ARB, Dart, generated l10n, docs). The source text is "শুরু করি". If you saw "শুরুরি" on screen, that's a font-shaping bug: it's in `docs/device-tests.md` (DT-D06).
- আপনি-register (আপনি, আপনার, করুন, দিন, নিন, লিখুন, …): none. The hits the checker flagged were false positives: দিনটা, যেদিন, ধ্যান.
- Invisible characters, double spaces, dangling hasanta, stacked vowel signs, non-NFC text: none.
- Every key exists in both languages.
- On purpose: `gallerySampleConjuncts` repeats conjuncts to test rendering; `statusBeforeStart` "শুরুর আগে" is correct (genitive), not a typo.

## Read-aloud notes for you

- App labels use first person (শুরু করি, করে ফেলেছি, আবার ধরি); instructions use তুমি imperative (ঠিক করো, বেছে নাও). Kaku always speaks as আমি.
- Dates and weekday names come from the `intl` package, not from this file.
- Phase 4 adds reminder strings and Kaku's notification lines in a separate file for review first.

## Kaku (mascot lines)

| Key | বাংলা | English |
|---|---|---|
| `kakuNotStarted` | এখনও শুরুই করোনি? আমি কিন্তু বসে আছি। | Not started yet? I'm right here, waiting. |
| `kakuStarted` | শুরু তো করেছ। শেষটাও করে ফেলো। | You've started. Now finish it. |
| `kakuRunning` | চলছে, চলুক। আমি পাহারায় আছি। | It's running. I'm keeping watch. |
| `kakuEmpty` | কা? | Caw? |
| `kakuFocus` | চুপ করে বসে আছি। তুমি কাজটা করো। | I'll sit quietly. You get on with it. |
| `kakuPaused` | থামলে? বেশিক্ষণ না কিন্তু। | Taking a break? Not too long, mind. |

## Today

| Key | বাংলা | English |
|---|---|---|
| `navToday` | আজ | Today |
| `navStreak` | টানা দিন | Streak |
| `navSettings` | সেটিংস | Settings |
| `todayEmptyTitle` | কিছুই নেই? তাহলে কাকে জ্বালাব? | Nothing here? Then who do I nag? |
| `todayEmptyMessage` | রোজ একটা কাজ ঠিক করো: বই, হাঁটা, তিলাওয়াত, যা খুশি। হয়ে না যাওয়া পর্যন্ত আমি মনে করিয়ে দিতে থাকব। | Pick one thing to do every day. I'll keep reminding you until it's done. |
| `todaySummary` | {total}টার মধ্যে {done}টা হলো | {done} of {total} done |
| `goalMinutes` | {count, plural, other{{count} মিনিট}} | {count, plural, =1{1 min} other{{count} min}} |
| `goalMarkDone` | করে ফেলেছি | I did it |
| `goalUndo` | ফিরিয়ে নাও | Undo |
| `goalDoneLabel` | হয়ে গেছে | Done |
| `goalPendingLabel` | এখনও বাকি | Not done yet |
| `addGoal` | কাজ যোগ করো | Add goal |
| `todayNothingTitle` | আজ ছুটি | Day off |
| `todayNothingMessage` | আজ কোনো কাজ নেই। জিরিয়ে নাও, পরের দিন আবার আসব। | Nothing scheduled today. Rest up, I'll be back next time. |
| `todayNextOn` | পরের দিন: {day} | Next: {day} |
| `todayAllDoneTitle` | সব হয়ে গেছে। | All done for today |
| `todayAllDoneMessage` | আজ আর জ্বালাব না। কাল আবার আসছি। | I'll leave you alone today. Back tomorrow. |
| `goalArchive` | তুলে রাখো | Archive |
| `goalRestore` | ফিরিয়ে আনো | Restore |
| `goalDelete` | কাজটা মুছে ফেলো | Delete goal |
| `goalEdit` | বদলাও | Edit |
| `goalArchivedNotice` | কাজটা তুলে রাখা হলো | Goal archived |
| `goalRestoredNotice` | কাজটা ফিরিয়ে আনা হলো | Goal restored |
| `goalDeletedNotice` | কাজটা মুছে ফেলা হলো | Goal deleted |
| `goalStart` | শুরু করি | Start |
| `goalContinue` | আবার ধরি | Continue |
| `goalBackToSession` | সেশনে ফিরি | Back to session |

## Focus timer

| Key | বাংলা | English |
|---|---|---|
| `focusTimeLeft` | {minutes, plural, =0{এক মিনিটের কম বাকি} other{{minutes} মিনিট বাকি}} | {minutes, plural, =0{Less than a minute left} =1{1 minute left} other{{minutes} minutes left}} |
| `focusPause` | একটু থামি | Pause |
| `focusResume` | আবার শুরু | Resume |
| `focusEnd` | শেষ করি | End session |
| `focusPaused` | থেমে আছে | Paused |
| `focusEndTitle` | আজ এখানেই থামবে? | Stop here for today? |
| `focusEndBody` | এতক্ষণ যা করেছ, সেটা গোনা থাকবে। | The time you've put in still counts. |
| `focusKeepGoing` | না, চালিয়ে যাই | Keep going |
| `focusCompleteTitle` | হয়ে গেছে! | Goal reached! |
| `focusCompleteBody` | আজও লেগে ছিলে। এবার আমি একটু ঘুমাই। | You stuck with it today. Nap time for me. |
| `focusDone` | ঠিক আছে | Done |
| `focusEndedTitle` | আজকের মতো থামলে | Stopped for now |
| `focusEndedBody` | যতটুকু করেছ, গোনা হয়ে গেছে। | What you did is counted. |
| `focusForDay` | {day}-এর হিসাবে গোনা হবে | Counts toward {day} |
| `focusClose` | বন্ধ করো | Close |
| `conflictTitle` | আরেকটা সেশন চলছে | A session is already running |
| `conflictBody` | “{goal}” চলছে। ওটাতে ফিরে যাও, নাহলে ওটা থামিয়ে এটা শুরু করো। | “{goal}” is in progress. Go back to it, or end it and start this one. |
| `conflictReturn` | ওটাতে ফিরি | Go back to it |
| `conflictEndAndStart` | ওটা থামিয়ে এটা শুরু করি | End it and start this |
| `miniBarOpen` | ফোকাস সেশন খোলো: {goal} | Open focus session: {goal} |

## Notifications and permission

| Key | বাংলা | English |
|---|---|---|
| `notifChannelName` | ফোকাস টাইমার | Focus timer |
| `notifChannelDescription` | সেশনের সময় পূরণ হলে জানায়। | Tells you when a focus session reaches its target. |
| `notifFocusDoneTitle` | হয়ে গেছে: {goal} | Done: {goal} |
| `notifFocusDoneBody` | আজকেরটা শেষ। আমি এবার চুপ। | That's today's done. I'll be quiet now. |
| `permTitle` | সময় হলে জানিয়ে দেব? | Get a heads-up when time's up? |
| `permBody` | সেশনের সময় পূরণ হলে একটা নোটিফিকেশন পাঠাব, অ্যাপ বন্ধ থাকলেও। না দিলেও টাইমার চলবে। | I'll send one notification when your session reaches its target, even if the app is closed. The timer works either way. |
| `permAllow` | হ্যাঁ, জানিও | Yes, tell me |
| `permNotNow` | এখন না | Not now |
| `settingsPreciseAlerts` | একদম ঠিক সময়ে জানাও | Precise end alerts |
| `settingsPreciseAlertsBody` | নোটিফিকেশন কয়েক মিনিট দেরিতে আসতে পারে। একদম ঠিক সময়ে পেতে এখানে ট্যাপ করে অনুমতি দাও। | Alerts may arrive a few minutes late. Tap to allow exact alarms. |

## Editor

| Key | বাংলা | English |
|---|---|---|
| `errorTitle` | কোথাও একটা গোলমাল হয়েছে | Something went wrong |
| `editorNewTitle` | নতুন কাজ | New goal |
| `editorEditTitle` | কাজটা বদলাও | Edit goal |
| `editorSave` | সেভ করো | Save |
| `editorPresets` | চাইলে এখান থেকে নাও | Start from |
| `presetRead` | বই পড়া | Read |
| `presetLanguage` | ভাষা শেখা | Learn a language |
| `presetExercise` | ব্যায়াম | Exercise |
| `presetStudy` | পড়াশোনা | Study |
| `fieldTitle` | কী করবে? | Goal |
| `fieldTitleHint` | যেমন: বই পড়া | e.g. Read a book |
| `fieldIcon` | আইকন | Icon |
| `fieldColor` | রং | Color |
| `fieldMinutes` | রোজ কতক্ষণ | Daily target |
| `fieldDays` | কোন কোন দিন | Repeat on |
| `minutesCustom` | নিজে লেখো | Custom |
| `minutesCustomLabel` | মিনিট | Minutes |
| `errorTitleEmpty` | কাজটার একটা নাম দাও। | Give your goal a name. |
| `errorTitleTooLong` | {max} অক্ষরের মধ্যে লেখো। | Use {max} characters or fewer. |
| `errorMinutesRange` | {min} থেকে {max} মিনিটের মধ্যে বেছে নাও। | Choose between {min} and {max} minutes. |
| `errorNoDays` | অন্তত একটা দিন বেছে নাও। | Pick at least one day. |
| `titleCounter` | {count}/{max} | {count}/{max} |
| `discardTitle` | বদলগুলো বাদ দেবে? | Discard changes? |
| `discardBody` | এই কাজে যা বদলেছ, সেভ হবে না। | Your edits to this goal won't be saved. |
| `discardConfirm` | বাদ দাও | Discard |
| `keepEditing` | আরও বদলাই | Keep editing |
| `selectedLabel` | বাছা হয়েছে | Selected |
| `iconBook` | বই | Book |
| `iconLanguage` | ভাষা | Language |
| `iconExercise` | ব্যায়াম | Exercise |
| `iconStudy` | পড়াশোনা | Study |
| `iconMeditate` | ধ্যান | Meditate |
| `iconWater` | পানি | Water |
| `iconMusic` | গান | Music |
| `iconCode` | কোড | Code |
| `iconWrite` | লেখা | Write |
| `iconWalk` | হাঁটা | Walk |
| `iconArt` | আঁকা | Art |
| `iconSleep` | ঘুম | Sleep |
| `colorTerracotta` | পোড়ামাটি | Terracotta |
| `colorHoney` | মধু | Honey |
| `colorSage` | পাতা | Sage |
| `colorTeal` | টিল | Teal |
| `colorSky` | আকাশি | Sky |
| `colorSlate` | স্লেট | Slate |

## Details, archive, history

| Key | বাংলা | English |
|---|---|---|
| `archivedGoalsTitle` | তুলে রাখা কাজ | Archived goals |
| `detailsLastSevenDays` | গত ৭ দিন | Last 7 days |
| `detailsRepeat` | কোন কোন দিন | Repeats |
| `everyDay` | প্রতিদিন | Every day |
| `deleteGoalTitle` | কাজটা মুছে ফেলবে? | Delete this goal? |
| `deleteGoalBody` | তালিকা থেকে সরে যাবে, কিন্তু আগের হিসাব থেকে যাবে। টানা দিন ঠিক থাকবে। | It disappears from your lists. Its history stays, so your streak stays accurate. |
| `archivedEmptyTitle` | তুলে রাখা কিছু নেই | No archived goals |
| `archivedEmptyMessage` | যে কাজ তুলে রাখবে, এখানে থাকবে। যখন খুশি ফিরিয়ে আনতে পারবে। | Goals you archive rest here. Restore one any time. |
| `archivedBadge` | তুলে রাখা | Archived |
| `statusCompleted` | হয়েছে | Done |
| `statusMissed` | হয়নি | Missed |
| `statusPending` | বাকি | Not done yet |
| `statusRestDay` | ছুটি | Rest day |
| `statusBeforeStart` | শুরুর আগে | Before start |
| `statusNoRecord` | হিসাব নেই | No record |
| `dayStatusLabel` | {day}: {status} | {day}: {status} |
| `repeatsOn` | কোন কোন দিন: {days} | Repeats: {days} |
| `errorSessionActive` | আগে চলতি সেশনটা শেষ করো। | Finish or end the focus session first. |

## Streak

| Key | বাংলা | English |
|---|---|---|
| `streakEmptyTitle` | টানা দিনের হিসাব এখানে থাকবে | Your streak starts here |
| `streakEmptyMessage` | আজকের কাজটা সেরে ফেলো, প্রথম দিনটা গোনা শুরু হবে। | Finish today's goal and day one starts counting. |
| `streakDays` | {count, plural, =0{এখনও কোনো দিন নেই} other{{count} দিন}} | {count, plural, =0{No days yet} =1{1 day} other{{count} days}} |
| `streakBadgeLabel` | টানা দিন: {days} | Streak: {days} |
| `streakInactiveHint` | আজকেরটা এখনও হয়নি | Not completed today |

## Settings and app

| Key | বাংলা | English |
|---|---|---|
| `appTitle` | লেগে থাকো | Lege Thako |
| `settingsTitle` | সেটিংস | Settings |
| `settingsTheme` | থিম | Theme |
| `themeSystem` | সিস্টেম | System |
| `themeLight` | লাইট | Light |
| `themeDark` | ডার্ক | Dark |
| `settingsLanguage` | ভাষা | Language |
| `languageSystem` | সিস্টেম | System |
| `languageEnglish` | English | English |
| `languageBangla` | বাংলা | বাংলা |
| `settingsOpenGallery` | উইজেট গ্যালারি | Widget gallery |
| `settingsSaveFailed` | সেটিংটা সেভ হলো না। অ্যাপ বন্ধ না করা পর্যন্ত এভাবেই থাকবে। | Couldn't save your setting. It applies until you close the app. |
| `actionRetry` | আবার চেষ্টা করো | Try again |
| `actionCancel` | বাতিল | Cancel |
| `actionContinue` | চালিয়ে যাও | Continue |
| `actionDelete` | মুছে ফেলো | Delete |
| `loading` | লোড হচ্ছে | Loading |
| `errorStorage` | ফোনে তোমার তথ্য পড়া বা সেভ করা গেল না। | We couldn't read or save your data on this phone. |
| `errorValidation` | যা লিখেছ, একবার দেখে নাও। | Please check what you entered. |
| `errorNotFound` | এই কাজটা আর খুঁজে পাচ্ছি না। | This goal isn't available any more. |
| `errorUnexpected` | হঠাৎ একটা সমস্যা হলো। আবার চেষ্টা করো। | An unexpected problem came up. Please try again. |
| `fatalErrorMessage` | অ্যাপের এই অংশটা খোলা গেল না। | This part of the app couldn't load. |
| `progressLabel` | {percent} হয়েছে | {percent} complete |

## Debug gallery (debug builds only)

| Key | বাংলা | English |
|---|---|---|
| `galleryTitle` | উইজেট গ্যালারি | Widget gallery |
| `galleryDarkMode` | ডার্ক | Dark |
| `galleryBangla` | বাংলা | বাংলা |
| `galleryLargeText` | ২০০% লেখা | 200% text |
| `galleryButtons` | বোতাম | Buttons |
| `galleryCards` | কার্ড | Cards |
| `galleryProgress` | অগ্রগতির বৃত্ত | Progress ring |
| `galleryStreak` | স্ট্রিক ব্যাজ | Streak badge |
| `galleryStates` | স্ক্রিনের অবস্থা | Screen states |
| `galleryTypography` | লেখার ধরন | Typography |
| `gallerySheet` | নিচের শিট | Bottom sheet |
| `galleryPrimary` | শুরু করি | Start focus |
| `gallerySecondary` | কাজটা বদলাও | Edit goal |
| `galleryText` | এখন নয় | Skip for now |
| `galleryDestructive` | কাজটা মুছে ফেলো | Delete goal |
| `galleryLoadingButton` | সেভ হচ্ছে | Saving |
| `galleryDisabled` | বন্ধ | Disabled |
| `galleryCardTitle` | বই পড়া | Read a book |
| `galleryCardBody` | প্রতিদিন ২০ মিনিট | 20 minutes a day |
| `galleryOpenSheet` | নিচের শিট খোলো | Open bottom sheet |
| `gallerySheetTitle` | কাজটা মুছে ফেলবে? | Delete this goal? |
| `gallerySheetBody` | টানা দিনের হিসাব থেকে যাবে। যখন খুশি নতুন কাজ ঠিক করতে পারবে। | Your streak history stays. You can set a new goal any time. |
| `gallerySampleLong` | রোজকার ছোট ছোট কাজ মিলেই বড় পরিবর্তন আসে। যেদিন গতি কম মনে হয়, সেদিনও থেমো না, রোজ হাজির থাকাটাই অভ্যাস গড়ে। | Small steps every day add up. Keep going, even on the days it feels slow, because showing up is what builds the habit. |
| `gallerySampleConjuncts` | ক্ষ্ম স্ত্র ন্ত্র ঙ্ক্ষ র্ক্স শ্রী দ্ধি ক্তৃ ষ্ণু হৃদয় রূপ কৃতজ্ঞ উজ্জ্বল স্বপ্ন | ক্ষ্ম স্ত্র ন্ত্র ঙ্ক্ষ র্ক্স শ্রী দ্ধি ক্তৃ ষ্ণু হৃদয় রূপ কৃতজ্ঞ উজ্জ্বল স্বপ্ন |
| `galleryKaku` | কাকু | Kaku |

