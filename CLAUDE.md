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

## Architecture

- MVVM, feature-first:
  - `lib/core`
  - `lib/features/<feature>/{data,domain,view_models,views,widgets}`
- Riverpod for state, go_router for navigation, Drift for the local database.
- Flow: View -> ViewModel -> Repository -> Service/Database.
- Views contain no business logic. ViewModels never use `BuildContext`.
- Offline-first, no login or backend in v1.

## Dates and time

- Streaks and daily logs use a date-only `LocalDate` value type. Never compare
  `DateTime`s to decide "same day". Don't carry over the old `isSameDay`.
- Store instants in UTC. Save the local date separately on each log, as a
  `LocalDate` for the day the user was in when it happened.
- Inject a `Clock`; never call `DateTime.now()` directly in logic.

## Material UI

- On Flutter 3.50+, `package:flutter/material.dart` is deprecated. Import
  `package:material_ui/material_ui.dart` instead.
- Use material_ui's own localization delegates
  (`GlobalMaterialLocalizations.delegates`), plus the app's generated l10n
  delegate.
- Before adding any UI package, check whether it still imports
  `package:flutter/material.dart`. If it does, prefer an alternative. If there
  is none, wrap it with `MaterialUiCompatibilityBridge` and write down why in
  a comment where it's used.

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
- Tests pass.
- No file breaks the size limit.
- You list what should be tested manually on a real phone.
