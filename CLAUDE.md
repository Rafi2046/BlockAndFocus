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
- In widget tests, `pump()` without a duration does not run Drift's
  zero-length stream timers; unmount and `pump(1ms)` before the test ends.

## Dates and time

- Streaks and daily logs use a date-only `LocalDate` value type. Never compare
  `DateTime`s to decide "same day". Don't carry over the old `isSameDay`.
- Store instants in UTC. Save the local date separately on each log, as a
  `LocalDate` for the day the user was in when it happened.
- Inject a `Clock`; never call `DateTime.now()` directly in logic.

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

- Palette A "Terracotta & Honey" in `core/theme/app_colors.dart`. `danger` is
  a crimson distinct from `primary`; destructive actions also need an icon or
  explicit label, never color alone. `streak` is a fill only; use `streakInk`
  for streak text and icons on surfaces.
- Tokens are ThemeExtensions, read via `context.colors`, `.spacing`, `.radii`,
  `.elevation`, `.motion`, `.textStyles` (`core/theme/theme_context.dart`).
- Goal colors come from `AccentPalette` (`context.accents.of(key)`): a fill
  for backgrounds and an ink for icons and text, both AA in each theme.
- Dark mode separates surfaces by tone and `borderSubtle`, not shadow alone.
- Touch targets at least 48dp. Pass durations through
  `context.motion.resolve(...)` so reduce-motion is respected.
- Fonts: Baloo Da 2 (headings) and Hind Siliguri (body), OFL, bundled with
  licenses registered; see `assets/fonts/README.md`. Line heights stay at or
  above the fonts' natural metrics so Bangla never clips, in every locale.
- Numbers: Latin digits have tabular figures in Baloo Da 2; Bangla digits
  don't in either font. For changing numbers (the timer), lay out each digit
  in a fixed-width cell sized to the widest digit.
- `/debug/gallery` (debug builds only) shows every shared widget. Add new
  shared widgets and their states to it.

## Code rules

- Target under 200 lines per file, hard limit 300 (generated files such as
  `*.g.dart` are exempt).
- Extract reusable UI into widget classes, not `_buildX()` methods.
- No hardcoded colors, spacing or user-facing strings: use theme tokens and
  l10n (English and Bangla).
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
7. Release

## Done means

- `flutter analyze` reports no issues.
- `flutter test` passes.
- `dart run tool/check_file_sizes.dart` reports nothing over 300.
- You list what should be tested manually on a real phone.
