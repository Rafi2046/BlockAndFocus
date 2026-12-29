# CLAUDE.md

This Flutter app is being rebuilt from scratch on the `rebuild` branch.

## Product

A goal reminder app with Duolingo-style motivation. The user sets a daily goal
(e.g. "Read a book, 20 minutes"). The app keeps reminding them until they
complete it. Completing goals builds a streak. Missing a day resets it to 0.

- **Focus timer (core v1):** the user starts a session for a goal (e.g. 20
  minutes). Reaching the target completes the goal for that day.
- **App blocking:** out of scope for v1, planned as an optional later feature.
  Build nothing for it now.

Use original branding: no Duolingo names, characters or artwork.

## Name and IDs

- Display name "Lege Thako" (Bangla in-app title "লেগে থাকো") may change. It
  lives only in: `android:label` in `android/app/src/main/AndroidManifest.xml`,
  `CFBundleDisplayName` in `ios/Runner/Info.plist`, and `appTitle` in
  `lib/core/l10n/arb/app_en.arb` and `app_bn.arb`. The launcher name is not
  localized.
- The Dart package is the neutral `goal_app`; don't rename it on a rebrand.
- The `com.example.block_and_focus` application ID must be finalized before
  Phase 6.
- Android build: Gradle 9.5.0, AGP 9.3.1, Kotlin 2.4.20. Flutter 3.50
  requires at least Gradle 9.3.1, AGP 9.1.1 and Kotlin 2.4.10.
  `app/build.gradle.kts` follows Flutter's AGP 9 template.

## Architecture

- MVVM, feature-first:
  - `lib/core`
  - `lib/features/<feature>/{data,domain,view_models,views,widgets}`
- Riverpod for state, go_router for navigation, Drift for the local database.
- Flow: View -> ViewModel -> Repository -> Service/Database.
- Views contain no business logic. ViewModels never use `BuildContext`.
- Offline-first, no login or backend in v1.

## Database and history

- Drift tables live in `lib/core/database`. build_runner is used for Drift
  only. After a schema change: bump `currentSchemaVersion`, then run
  `dart run build_runner build --delete-conflicting-outputs` and
  `dart run drift_dev make-migrations` (exports `drift_schemas/` and the
  migration test helpers in `test/drift/`).
- History rules (`features/goals/data/history_sync.dart`): one log per goal
  per scheduled day. Past pending days become missed; completed rows and
  recorded minutes are never changed or lost. If the clock goes back
  (`today <= history_through`), future untouched rows are removed and a
  missed today returns to pending.
- `completed_minutes` holds only real tracked minutes. Manual completion
  sets status and method only; undo is for today's manual completions.
- Days with a focus session (any state) are never removed by a clock-back
  reconcile, and backfill doesn't mark a day missed while its session is
  active.

## Focus timer

- `focus_sessions` (schema v2): at most one running or paused session,
  enforced by a unique partial index. A session counts toward the day it
  started (`date`). Planned seconds = what remained of that day's target.
- Elapsed time comes only from saved UTC instants: `accumulated_seconds`
  plus (now - `last_resumed_at`), never negative, capped at planned.
  `completesAt` is the instant the target is reached and becomes the log's
  `completed_at`.
- Finishing is idempotent: a conditional update on an active state; time is
  credited to the log only when exactly one row changed
  (`session_finalizer.dart`).
- `SessionRecovery` runs on launch, resume, before starting and before a
  notification opens a session: future timestamps are reset to now
  (keeping accumulated time), due sessions complete at `completesAt`, and a
  previous-day pause over 30 minutes is ended, counted from the later of
  the pause and midnight.
- `SessionSupervisor` checks every second only in the foreground, comparing
  the wall clock with a monotonic stopwatch (`ForegroundAnchor`) to undo
  clock jumps. On background it checkpoints and drops the anchor; on
  resume it recovers from saved UTC, then takes a new anchor. Never trust
  the stopwatch across a background period (it stops in deep sleep).
- A goal with an active session can't be edited, archived or deleted.
  Mark as done saves the session's time first, then ends it.
- Each completed session is celebrated once (last id in preferences, not
  the schema); sessions of deleted goals are skipped.

## Notifications

- Behind `NotificationService` (fake in tests: `FakeNotificationService`).
  Android only for now: monochrome `ic_stat_focus`, channel created on each
  schedule so its name follows the app language.
- Alerts are inexact by default. Exact only when the user allows
  `SCHEDULE_EXACT_ALARM` from Settings ("Precise end alerts"). Never
  declare `USE_EXACT_ALARM`. No foreground service.
- Permission is asked in context at the first Start, once. The timer must
  work without it.
- Notification taps carry `focus:<sessionId>`; they work through the
  plugin's own intent, not a deep link, so Flutter's release-mode intent
  verification doesn't affect them.

## Reminders

- The planner (`features/reminders/domain`) is pure: snapshot + now + zone
  + budget in, reminders out. Every scheduling rule lives and is tested
  there; device bugs are fixed in `data/` or `core/notifications`, not in
  the planner. Plan doc: `docs/plans/phase-4-reminders.md`.
- One stream: it fires at the shortest interval among the due goals; the
  lead goal is named and the others are mentioned. Gentle 2 h, Normal 45 min,
  Crazy 10 min (stored key `persistent`, shown as নাছোড়বান্দা; never rename).
  Tone goes by time since the lead came due, not by count. A final reminder
  comes 15 min before quiet hours (or midnight). Then a fade: days 2–7 get
  8/5/3/2/2/1, and nothing after.
- Budgets (`ReminderBudget`): Android 172 (of about 500 alarms), iOS 63
  (64 minus the timer). Thin evenly; never drop the final reminder.
- Snooze pauses the whole stream; "আজ আর না" mutes one goal for today
  (`reminder_mutes`, never `daily_logs`). A running session silences
  everything; a pause resumes reminders after 15 min with the paused lines.
- Ids: timer 1, test 2, reminders `10000 + epochMinute % 20160`, stable per
  minute, so re-plans touch only what changed. The applier diffs against
  the plugin's pending list.
- `ReminderEngine` (load → plan → render → apply) is shared by the app's
  `ReminderCoordinator` and the background action isolate. After applying
  it re-reads its input and re-plans if anything changed (stale plan race).
- Snooze and mute run in the plugin's background isolate
  (`reminderActionEntry`, `ActionBroadcastReceiver`) on their own
  connection. Both connections use WAL and `busy_timeout`. The open app
  notices through `ExternalWriteWatcher` (`PRAGMA data_version`, pinged
  over `IsolateNameServer`, plus a 2 s foreground poll).
- Settings the action isolate needs (master, quiet hours, snooze, locale)
  live in `reminder_state`, not preferences. Recording a plan must never
  write a table the coordinator watches (that would loop).
- Kaku's reminder lines wait for approval in
  `docs/copy/kaku-reminder-lines.md`; until then every title is
  `reminderInterimTitle`. Large icons come from
  `tool/render_kaku_icons_test.dart`; keep them in `res/raw/keep.xml`.
- `/debug/reminders` (debug builds) shows the plan, pending count, last
  fired (derived) and last action; developer text there isn't localized.
- Settings pages go through `SystemSettings` (`MainActivity.kt` channel),
  always falling back to the app's settings page. Never request
  `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS`.

## Testing notes

- In widget tests, `pump()` without a duration does not run Drift's
  zero-length stream timers; use `finishApp(tester, container)` before the
  test ends.
- Screens with a running timer never settle: pump fixed durations instead
  of `pumpAndSettle`. Create database rows in the test zone, not in
  `runAsync`, and don't `await stream.first` on a Drift stream inside a
  widget test.
- Run long test commands with a timeout or watchdog; a hung widget test
  can outlive `--timeout`.
- `createTestContainer` turns reminders and the external-write poll off;
  pass `planReminders: true` to test them. Fakes:
  `FakeNotificationService` (taps, tray), `FakeSystemSettings`.

## Dates and time

- Streaks and daily logs use a date-only `LocalDate` value type. Never compare
  `DateTime`s to decide "same day". Don't carry over the old `isSameDay`.
- Store instants in UTC. Save the local date separately on each log, as a
  `LocalDate` for the day the user was in when it happened.
- Inject a `Clock`; never call `DateTime.now()` directly in logic.
- Times of day go through `formatClock` / `context.clock`: the phone's
  12/24-hour setting, Bangla day parts in 12-hour ("রাত ১০:৩০").

## Material UI

- On Flutter 3.50+, `package:flutter/material.dart` is deprecated. Import
  `package:material_ui/material_ui.dart` instead.
- Use `appLocalizationsDelegates` from `core/l10n/l10n.dart` (material_ui's
  delegates plus ours), never the generated
  `AppLocalizations.localizationsDelegates`, which uses deprecated ones.
- Before adding any UI package, check whether it still imports
  `package:flutter/material.dart`. If it does, prefer an alternative. If there
  is none, wrap it with `MaterialUiCompatibilityBridge` and write down why in
  a comment where it's used.

## Design system

- Identity "Kaku" (কাকু), a nagging rooftop crow. The rules, voice and
  per-screen checklist live in `.claude/skills/lege-thako-design/SKILL.md`:
  load it for any UI, copy or notification work.
- Palette in `core/theme/app_colors.dart`: concrete and soot with one
  signal yellow (`signal`, a fill only, once per screen). `danger` is a
  crimson; destructive actions also need an icon or explicit label, never
  color alone. `streak` is an amber fill only; use `streakInk` for streak
  text and icons on surfaces.
- Tokens are ThemeExtensions, read via `context.colors`, `.spacing`, `.radii`,
  `.elevation`, `.motion`, `.textStyles` (`core/theme/theme_context.dart`).
- Goal colors come from `AccentPalette` (`context.accents.of(key)`): a fill
  for backgrounds and an ink for icons and text, both AA in each theme. The
  keys are stored in the database; never rename them.
- No card around everything: group with space and `HairlineRow`; cards only
  for things that float. Corners 2-4dp, no pills; `*_sharp` icons.
- Dark mode separates surfaces by tone and `borderSubtle`, not shadow alone.
  The focus screen and mini session bar always use the dark theme.
- Touch targets at least 48dp. Pass durations through
  `context.motion.resolve(...)` so reduce-motion is respected. Kaku's
  animations are finite (screens must settle in tests).
- Fonts: Anek Bangla SemiCondensed (headings, numerals) and Hind Siliguri
  (body), OFL, bundled with licenses registered; see `assets/fonts/README.md`.
  `AppTypography.heightBehavior` (app-wide) keeps each paragraph's first
  ascent and last descent at the font's full metrics, so Bangla never
  clips; `height` only sets the pitch between wrapped lines (headings 1.55,
  measured against Anek Bangla's real vowel-sign extents). Don't drop it
  below that, and keep the behavior when adding a `MaterialApp`.
- Numbers: digits are proportional in both fonts, Latin and Bangla. For
  changing numbers (the timer), lay out each digit in a fixed-width cell
  sized to the widest digit.
- `/debug/gallery` (debug builds only) shows every shared widget. Add new
  shared widgets and their states to it.

## Code rules

- Target under 200 lines per file, hard limit 300 (generated files such as
  `*.g.dart` are exempt).
- Extract reusable UI into widget classes, not `_buildX()` methods.
- No hardcoded colors, spacing or user-facing strings: use theme tokens and
  l10n (English and Bangla). Bangla copy is spoken তুমি-register, written
  first; see the design skill.
- Handle loading, empty and error states on every screen.
- Check pub.dev for current stable versions before adding a package.

## Roadmap

Work on one phase at a time. Don't start the next phase without the user's
approval.

1. Foundation and design system
2. Goals and database
3. Focus timer
4. Reminders
5. Streak
6. Onboarding and polish
7. Release: before submitting, complete the Play Console declaration for
   `SCHEDULE_EXACT_ALARM` (or remove it), and finalize the application ID.

## Done means

- `flutter analyze` reports no issues.
- `flutter test` passes.
- `dart run tool/check_file_sizes.dart` reports nothing over 300.
- You list what should be tested manually on a real phone.
