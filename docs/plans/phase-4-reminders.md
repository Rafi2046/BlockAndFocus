# Phase 4 plan: reminders

Status: **built** (rev 2, §0b). Where §0b and a later section disagree,
§0b wins. What changed while building is in §0c. Kaku's lines are still
waiting for approval.

## 0. Preconditions

- Working tree clean: yes, after the design-pass commits (`b41734d`…`9479ea4`)
  and the docs commit that adds this plan.
- Phase 3 screen-lock test: **waived** by you. It's `DT-F01`/`DT-F02` in
  `docs/device-tests.md`, status NOT TESTED.
- Visual review of the design pass is pending; Phase 4 UI follows the
  design skill and may move with it.

## 0b. Approved decisions and changes (rev 2)

**Decisions**

- Existing and new goals: reminders **on**, intensity **Normal**. No one-time
  notice. The v3 migration sets `reminders_enabled = 1` for every goal and
  leaves the stored intensity as it is (all goals are `normal` today).
- Paused session: reminders resume 15 minutes after the pause, using the
  **paused** line pool ("{goal} থেমে আছে…"), and "শুরু করি" resumes that session.
- Android code for settings pages: yes. Every intent falls back to the app's
  own system settings page (`ACTION_APPLICATION_DETAILS_SETTINGS`). No
  `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS`.
- Crazy is labelled "নাছোড়বান্দা" / "Crazy".

**1. Platform budgets.** The 64 limit is iOS only. Budgets are a planner
input (`ReminderBudget`), so both are unit-tested:

| | Android | iOS (planner only; no iOS build yet) |
|---|---|---|
| Hard limit | ~500 alarms per app (AOSP; Samsung similar) | 64 pending |
| Reserved | timer 1, test 1 | timer 1 |
| Today, regular | ≤ 150 | ≤ 41 |
| Today, final | 1, always reserved | 1, always reserved |
| Days 2–7 (fade) | ≤ 21 | ≤ 21 |
| **Total** | **≤ 174 (≈ 35% of 500)** | **≤ 63** |

A full Crazy day 07:00–22:15 needs 92 regular slots; 00:00–23:45 with quiet
hours off needs 143. Both fit Android's 150 without thinning. When a day has
more candidates than its budget (iOS, or an extreme Android setup), the
planner **thins evenly across the whole day** (keeps every k-th candidate,
always the first) instead of stopping early, and the final reminder is
never dropped.

**2. Live refresh.** A background action writes through another SQLite
connection, which Drift streams can't see. The open app refreshes by:

- **Instant ping:** the background handler sends a message to a port the
  main isolate registered with `IsolateNameServer`. That works whenever the
  app's process is alive, which it is when the app is open, so even if only
  the shade was pulled down.
- **Fallback:** the app compares SQLite's `PRAGMA data_version` (it changes
  only when *another* connection commits) on every lifecycle change and every
  2 s while in the foreground. On a change it tells Drift that all tables
  changed, and every stream re-reads.
- Tested with two real connections to one temp file.

**3. Stale schedule race.** "Whichever runs last" isn't enough when the
last process read old data. The engine re-reads its input **after
applying**: if the snapshot (everything the planner reads, except `now`)
differs from the one it planned from, it plans and applies again (up to 5
rounds). Each process writes its change *before* its own read, so the last
process to finish always holds the newest data. Tested: completion racing
with snooze, with the slow, stale engine applying last.

**4. Crazy setup.** Choosing Crazy without precise alerts shows the likely
delay ("ফোন ঘুমালে ১০ মিনিটের ডাক ৩০–৬০ মিনিট পরে আসতে পারে") and a
button to the precise-alerts page. "এভাবেই চলুক" continues without it.

**5. Snooze and mute.** Snooze pauses the **whole stream** for 15 minutes.
"আজ আর না" mutes **only that goal** for today; the stream continues for the
others.

**6. Start label.** Checked: `goalStart` is `U+09B6 U+09C1 U+09B0 U+09C1
U+0020 U+0995 U+09B0 U+09BF` = "শুরু করি", two words. No change needed;
DT-D06 checks the device rendering.

**Further refinements found while designing (not changes to the brief)**

- **Stable ids.** A reminder's notification id comes from its minute
  (`10000 + epochMinute mod 20160`, unique across 14 days). A re-plan then
  touches only reminders that actually changed. That matters because the
  plugin rewrites its whole saved list on every schedule call.
- **Grid cadence.** Reminders sit on a grid anchored at the goal's start
  time. A snooze adds one reminder at its end and drops grid points closer
  than half an interval after it. The rest of the day stays unchanged, so a
  snooze costs a handful of plugin calls instead of ~80.
- **Zone rules** are a planner input (device zone in the app, fixed offsets
  in tests), so time zone changes are unit-tested without touching the host
  clock.
- **No `reminder_schedule` diff table.** The applier diffs against the
  plugin's own pending list, which is the only truth that matters. A small
  `reminder_log` table keeps what was applied, for the debug screen's "last
  fired" (pruned after 2 days).

## 0c. As built: differences from this plan

- **Permission isn't asked when reminders are switched on.** Reminders are
  on by default for every goal, so a prompt on toggle would rarely appear.
  The first Start still asks, once (Phase 3). Where reminders are set
  (Settings, editor), a calm note shows when notifications are off.
- **No `reminder_schedule` table and no `active_date` or `last_planned_at`
  columns.** The applier diffs against the plugin. `reminder_log` keeps
  what was applied, and its newest `applied_at` is "last planned". Writing
  the state row after each plan would have woken the coordinator again.
- **Large icon on a signal-yellow disc.** The beak is drawn in crow shade
  there, because a yellow beak on yellow would vanish.
- **Body text and button labels** (from the lines file's "supporting
  strings") are wired in, because actions need labels. The 55 pool lines
  aren't; titles use one interim line, `reminderInterimTitle`.
- **Battery steps keep the system's English menu names** inside Bangla
  sentences, because that's what most phones show. Please check this
  during review.

## 1. Behaviour in one paragraph

Each goal has reminders on/off, a start time and an intensity: Gentle (every
2 h), Normal (every 45 min) or Crazy (every 10 min, opt-in, labelled
"নাছোড়বান্দা" in Bangla). All goals feed **one** reminder stream: at most one
notification on screen, naming the most relevant unfinished goal and
mentioning the rest. It repeats until every goal is done or muted, the day
ends, or quiet hours begin (default 22:30–07:00, editable, may cross
midnight), with one final reminder 15 minutes before that boundary. Nothing
fires during a running focus session. Kaku's tone escalates through the day:
friendly → impatient → dramatic → sulking.

## 2. Architecture: pure planner, thin plugin layer

```
           ┌──────────── inputs (snapshot) ────────────┐
 goals ─┐  │ goals + reminder settings, today's logs,  │
 logs ──┤  │ mutes, active session, snooze, quiet hours,│
 session┤→ │ master switch, fast-intervals flag, now    │
 state ─┘  └───────────────────┬───────────────────────┘
                               ▼
                    ReminderPlanner.plan()      ← pure Dart: no Flutter,
                               │                  no plugin, no DB, no clock
                               ▼
             List<PlannedReminder>  (slot id, instant, lead goal,
                                      other goals, tier, line id, kind)
                               ▼
        ReminderRenderer (l10n) → NotificationContent per reminder
                               ▼
        ReminderApplier: diff vs `reminder_schedule` table and the
        plugin's pending ids → cancel / schedule only the difference
                               ▼
                      NotificationService (plugin)
```

- **The planner is pure.** `features/reminders/domain/` imports only
  `core/time` value types and domain models. A device-only bug (Doze,
  vendor, plugin, background isolate) gets fixed in `data/` or
  `core/notifications/` without touching `domain/`. Every scheduling rule
  lives in the planner and is unit-tested there.
- **Line choice is deterministic and pure too:** a per-day seeded shuffle
  per tier, so there's no stored "recent lines" state, and the background
  isolate picks the same lines as the app.
- **One engine function** (`ReminderEngine.replan()`: load snapshot → plan →
  render → apply) is called by the app's coordinator and by the background
  action handler. That's the same code in both places.

## 3. Rules the planner implements

- **Due goal at time t:** reminders on (goal and master), scheduled today,
  not done, not muted today, t ≥ its start time, t outside quiet hours, t
  before midnight.
- **Cadence:** the stream fires every *shortest interval among the goals due
  at that moment*. When a goal becomes due (its start time), the stream
  fires at that time if ≥ 5 min have passed since the last reminder, then
  continues at the new cadence.
- **Lead goal:** the highest intensity first, then the longest waiting
  (earliest start), then the fewest minutes left. The body mentions the
  others: "আর বিকেলে হাঁটা, তিলাওয়াতও বাকি".
- **Tier (Kaku's tone)** by time since the lead goal's first reminder today:
  < 1 h friendly, 1–3 h impatient, 3–6 h dramatic, ≥ 6 h sulking. The final
  reminder uses its own pool. Days the app wasn't opened use the "away" pool
  (see §6).
- **Final reminder:** at `min(quiet start, midnight) − 15 min`, if anything
  is still due; regular reminders in the 10 minutes before it are dropped.
- **Running session:** nothing in `[now, completesAt)`. A session covers the
  goal's remaining target, so the goal is treated as done at `completesAt`;
  other goals resume their cadence from there. If the session ends early,
  the app re-plans.
- **Paused session (my proposal; the spec only covers running):** reminders
  resume 15 minutes after the pause, so a forgotten pause doesn't silence
  Kaku for the rest of the day.
- **Snooze** (whole stream, since it's one stream): nothing before
  `now + 15 min`; one reminder then, and the cadence continues from it.
  Snoozing into quiet hours means nothing until they end.
- **Mute "আজ আর না":** the lead goal of the tapped notification is out of
  every reminder for the rest of today's local date. It is not marked done,
  and tomorrow it's back.
- **Replacing in the tray:** each reminder has Android `timeoutAfter` equal to
  the gap to the next reminder (+1 min), so the old one disappears as the new
  one arrives. On every re-plan the app also cancels delivered reminders
  that are now stale.

## 4. Sample day: 3 goals, nothing done

Goals: তিলাওয়াত 15 min, Gentle, 07:00 · বই পড়া 20 min, Normal, 09:00 ·
বিকেলে হাঁটা 30 min, Crazy, 17:00. Quiet hours 22:30–07:00. Planned at 06:30.

| Time | Lead (tier) | Mentions | Why |
|---|---|---|---|
| 07:00 | তিলাওয়াত (friendly) | — | Quiet hours end; Gentle, next in 2 h |
| 09:00 | বই পড়া (friendly) | তিলাওয়াত | বই পড়া starts; Normal outranks Gentle → 45 min |
| 09:45 | বই পড়া (friendly) | তিলাওয়াত | |
| 10:30, 11:15 | বই পড়া (impatient) | তিলাওয়াত | 1–3 h |
| 12:00, 12:45, 13:30, 14:15 | বই পড়া (dramatic) | তিলাওয়াত | 3–6 h |
| 15:00, 15:45, 16:30 | বই পড়া (sulking) | তিলাওয়াত | ≥ 6 h |
| 17:00 | হাঁটা (friendly) | বই পড়া, তিলাওয়াত | Crazy outranks → 10 min |
| 17:10 … 17:50 (5) | হাঁটা (friendly) | both | |
| 18:00 … 19:50 (12) | হাঁটা (impatient) | both | |
| 20:00 … 22:00 (13) | হাঁটা (dramatic) | both | |
| 22:15 | final | all three | 15 min before quiet hours |

That's 43 regular reminders plus the final one. Android holds them all
(§0b). On iOS (41 + final) the planner would thin them evenly across the
day. In practice the user acts during the day, and every action and every
app open re-plans from *now*
with a fresh budget:

- তিলাওয়াত done at 08:10 → from 09:00 on it's no longer mentioned.
- বই পড়া done at 13:05 → 13:30–16:30 disappear; silence until 17:00.
- "১৫ মিনিট পরে" at 18:02 → 18:10 is dropped, next at 18:17, then 18:27…
- "আজ আর না" on হাঁটা at 19:00 → nothing due → silence; no final reminder.

## 5. Notification budget

Superseded by §0b.1 (per-platform budgets). Ids: timer `1`, test `2`,
reminders `10000–30159` (from the minute, §0b). The applier cancels any
pending id in the reminder range that isn't in the plan, so a crash
mid-apply heals on the next run.

## 6. If the app isn't opened: days 1, 3, 7

"Day 1" is the day the app (or a notification action) last re-planned.

| Day | Reminders | Spacing | Tone |
|---|---|---|---|
| 1 | Full cadence (≤ 42) | As in §3/§4 | Escalates |
| 2 | ≤ 8 | Even, from the earliest start to the final; Crazy treated as Normal | friendly → impatient |
| 3 | ≤ 5 | Even (e.g. 07:00, 11:00, 15:00, 18:45, 22:15) | "away" pool: kind sulking |
| 4 | ≤ 3 | Even | away |
| 5 | ≤ 2 | Morning and evening | away |
| 6 | ≤ 2 | Morning and evening | away |
| 7 | 1 | At the earliest goal's start time: "আমি এখানেই আছি। যখন ইচ্ছা, ফিরে এসো।" | away |
| 8+ | none | | |

Each day only names goals scheduled that weekday. Opening the app, or
tapping any action, restarts this table from day 1.

## 7. Actions and the background isolate

| Button | Opens app? | What happens |
|---|---|---|
| শুরু করি | Yes (`showsUserInterface`) | The app opens → `SessionRecovery` → start that goal's session through the existing start flow (conflict sheet if another runs) → focus screen. The running session silences reminders. |
| ১৫ মিনিট পরে | No | Background engine: write `snoozed_until = now + 15 min`, re-plan, apply. The tapped notification is dismissed. |
| আজ আর না | No | Background engine: insert `(lead goal, today)` into `reminder_mutes`, re-plan, apply. |

Tapping the body opens Today.

**Flow when the app is killed** (also when it's open: the plugin always
sends no-UI actions to a separate background engine):

1. Android's `ActionBroadcastReceiver` (added to the manifest) starts a
   background Flutter engine and calls our top-level
   `@pragma('vm:entry-point') reminderActionEntry(response)`.
2. `DartPluginRegistrant.ensureInitialized()`; open a **second SQLite
   connection** to the same file (`goal_app`).
3. One idempotent write: a snooze `UPDATE`, or `INSERT OR IGNORE` for a mute.
4. `ReminderEngine.replan()` reads goals, logs, session, mutes and state from
   the DB. The locale and settings it needs are stored in the DB too, not
   in SharedPreferences, so nothing depends on the main isolate's
   preference cache. It renders with `lookupAppLocalizations(storedLocale)`
   and applies through the plugin.
5. Close the connection. Target: under 2 s.

**Avoiding conflicts with the open app:**

- Both connections use `PRAGMA journal_mode=WAL` (readers never block the
  writer) and `busy_timeout=5000` (a rare simultaneous write waits instead
  of failing with "database is locked"). This is set once in the
  `driftDatabase(native: DriftNativeOptions(setup: …))` callback.
- Background writes are single statements and idempotent, so a retry or a
  double tap is harmless.
- Both sides re-plan from the DB, and applying is idempotent (§5). Whichever
  applies last wins, and the result is the same plan.
- The open app's Drift streams don't see writes from another connection.
  The coordinator therefore re-reads and re-plans on every
  `inactive → resumed` transition (pulling down the shade triggers it) and on
  app resume.
- **Rejected:** drift's `shareAcrossIsolates`. Its server isolate would live
  in whichever engine opened the DB first. If that's the short-lived
  background engine, the app's connection dies with it.

## 8. When the schedule is rebuilt

| Trigger | How |
|---|---|
| App open, resume, `inactive → resumed` | Lifecycle listener in the coordinator |
| Done, undo, edit, archive, delete, restore | Reactive: the coordinator watches goals, today's logs, mutes and the session (no repository changes) |
| Session start, pause, end, complete | `sessionSupervisorProvider` |
| Midnight / date change | `currentDateProvider` (the app is open); otherwise days ahead are already scheduled |
| Language change | `appLocaleProvider`; the channel is re-created with the new name |
| Time zone change | On the next open or resume. **Known gap:** while killed, alarms keep their UTC instants. Fixing that needs a native receiver plus a background engine, so I'll ask before adding one. |
| Reboot | The plugin's existing `ScheduledNotificationBootReceiver` restores saved notifications; no code of ours runs |
| Master switch, quiet hours, permission granted or exact alerts changed | Settings view model → coordinator |

Re-plans are debounced (300 ms) and run one after another, like
`TimerAlerts`.

## 9. Doze and what delay to expect (to be measured, DT-R02)

We keep the existing approach: `inexactAllowWhileIdle` by default,
`exactAllowWhileIdle` only when the user allowed precise alerts.

- **Screen on, in use:** inexact usually within a minute or two; exact
  within seconds.
- **Screen off, early idle (light Doze):** alarms batch into frequent
  maintenance windows; expect +0–10 min.
- **Deep Doze (unplugged, still, screen off for a while):** "allow while idle"
  alarms are rate-limited per app (roughly one per ~9 minutes), and inexact
  ones can wait for maintenance windows that stretch toward an hour or
  more.
  - **Crazy (10 min):** about 10–20 min apart with precise alerts; 30–60+ min
    without. The notification may arrive in clumps after a maintenance
    window.
  - **Normal (45 min) and Gentle (2 h)** are barely affected in relative
    terms.
- **App standby buckets** (rarely used apps get fewer alarms) and **vendor
  battery managers** (Samsung sleeping apps, Xiaomi autostart, Oppo/Vivo
  background freeze) can delay alarms by hours or drop them. Hence the
  battery help screen.
- No foreground service, background-task package or build version change.
  Choosing Crazy suggests turning on precise alerts.

## 10. Data: schema v3 (tested migration, no data loss)

There are no per-goal on/off, mute or snooze columns today, so:

| Change | Purpose |
|---|---|
| `goals.reminders_enabled BOOL NOT NULL DEFAULT 1` | Per-goal on/off |
| `reminder_mutes(goal_id → goals, date, PK(goal_id, date))` | "আজ আর না". A separate table, so it never touches the history rules for `daily_logs` |
| `reminder_schedule(notification_id PK, fires_at, lead_goal_id?, kind, line_id, digest)` | What's applied, for the diff and the debug screen |
| `reminder_state` (single row, `CHECK id = 1`): `master_enabled`, `quiet_start`, `quiet_end`, `snoozed_until?`, `locale_tag`, `fast_intervals` (debug), `last_planned_at`, `last_action`, `last_action_at` | Everything the background isolate needs, in the DB |

- The existing `reminder_start_minutes` and `reminder_intensity` stay. The
  stored key `persistent` is kept and shown as Crazy / নাছোড়বান্দা; the Dart
  enum becomes `crazy` with a key mapping.
- Bump `currentSchemaVersion` to 3, run build_runner and
  `drift_dev make-migrations`. Migration test: v2 database with goals, logs
  and sessions → v3, every row intact, defaults correct.

## 11. Kaku's lines

- **First deliverable after approval:** `docs/copy/kaku-reminder-lines.md` for
  your review. I won't wire the lines in until you approve them.
- Pools: friendly, impatient, dramatic, sulking (10 each), final (4), away
  (4). That's ≥ 48 Bangla lines in spoken তুমি-register, written first; English
  gets the same pools (≥ 30).
- Placeholders: `{goal}` only. Lines never mention health, family, religion,
  guilt or streak numbers, and must read naturally with any goal title,
  including religious ones like "তিলাওয়াত".
- No repeats: a seeded shuffle per day and tier; never the same line twice
  in a row, and no repeat within the last 6.
- They go into the ARB files as numbered keys; the planner refers to line
  ids, and the renderer resolves them.
- **Images:** Kaku as the Android *large icon* (not BigPicture). The PNGs are
  rendered from `KakuPainter` by a tool test into `res/drawable-nodpi/`.
  Friendly is watching; impatient and dramatic are shouting; sulking adds a
  new back-turned `sulking` pose; final and away are asleep. I keep them only
  if DT-R13 shows them reliably; otherwise the monochrome small icon alone.

## 12. UI

- **Goal editor, "Reminders" section:** switch, start time, intensity picker
  (Gentle / Normal / Crazy). Choosing Crazy opens a preview sheet: a timeline
  (১৭:০০, ১৭:১০, ১৭:২০ …), three sample lines, the battery note, and "হ্যাঁ,
  নাছোড়বান্দাই চাই" / "থাক". Turning reminders on asks for notification
  permission in context, if never asked.
- **Settings:** master switch, quiet hours (two time pickers, crossing midnight
  allowed, start ≠ end), permission status (notifications, precise alerts,
  battery optimization) with buttons to the system pages, "test
  notification", and a "Battery help" screen.
- **Battery help:** per vendor (Samsung, Xiaomi, Oppo, Vivo, plus "other")
  short Bangla and English steps, a button to Android's battery-optimization
  list, and the vendor page where a known intent exists (falling back to app
  details). This needs a small `MethodChannel` in `MainActivity.kt`
  (`openBatterySettings`, `openVendorBackgroundSettings`,
  `isIgnoringBatteryOptimizations`). That's native code, but no foreground
  service, background package or build change. No
  `REQUEST_IGNORE_BATTERY_OPTIMIZATIONS` (Play policy).
- **Permission denied:** a calm Kaku (asleep) line, "নোটিফিকেশন বন্ধ, তাই আমি
  চুপ।" with one button to the system page. No nagging banners elsewhere.

## 13. Debug-only reminders screen (`/debug/reminders`, `kDebugMode`)

- Permissions: notifications, precise alerts, battery optimization.
- State: master switch, quiet hours, snooze until, today's mutes, locale.
- The next 7 days' plan: time, kind, lead, mentions, tier, line id; budget
  used (n/63 + timer).
- Applied vs plugin pending ids, with a mismatch warning.
- **Last fired:** the latest applied reminder whose time has passed. That's
  *derived*: Android doesn't report delivery time without native hooks.
  Also the last action, its time, and which isolate handled it.
- Buttons: re-plan now, send test now, fast intervals (Gentle 4 min, Normal
  2 min, Crazy 1 min, snooze 1 min), clear snooze and mutes.

## 14. File tree (new or changed)

```
lib/features/reminders/
  domain/  reminder_planner.dart  quiet_hours.dart  cadence.dart  budget.dart
           line_picker.dart  planner_input.dart  planned_reminder.dart
           reminder_settings.dart
  data/    reminder_store.dart  snapshot_loader.dart  reminder_renderer.dart
           reminder_applier.dart  reminder_engine.dart  reminder_actions.dart
           background_entry.dart
  view_models/  reminder_coordinator.dart  reminder_settings_view_model.dart
                reminder_debug_view_model.dart
  views/   reminder_debug_screen.dart  battery_help_screen.dart
  widgets/ quiet_hours_tile.dart  reminder_permission_tile.dart
           test_notification_tile.dart  reminders_master_tile.dart
lib/features/goals/widgets/  reminder_section.dart  intensity_picker.dart
                              crazy_preview_sheet.dart
lib/features/goals/domain/reminder_intensity.dart        (crazy + key map)
lib/core/database/tables/  reminder_mutes_table.dart  reminder_schedule_table.dart
                           reminder_state_table.dart  goals_table.dart (+column)
lib/core/database/app_database.dart                     (v3, WAL, busy_timeout)
lib/core/notifications/  notification_service.dart       (actions, large icon,
                         local_notification_service.dart   timeout, showNow,
                         system_settings_channel.dart       pending ids)
lib/core/widgets/kaku/kaku_painter.dart                  (+ sulking pose)
lib/core/l10n/arb/app_{en,bn}.arb                        (UI strings, lines)
android/app/src/main/AndroidManifest.xml                 (ActionBroadcastReceiver)
android/app/src/main/kotlin/.../MainActivity.kt          (settings channel)
android/app/src/main/res/drawable-nodpi/kaku_*.png       (large icons)
drift_schemas/  test/drift/                              (v3 exports, migration)
tool/render_kaku_icons_test.dart
test/features/reminders/  planner_*_test.dart  line_picker_test.dart
  quiet_hours_test.dart  applier_test.dart  actions_test.dart
  coordinator_test.dart  reminder_section_test.dart  settings_test.dart
docs/copy/kaku-reminder-lines.md  docs/device-tests.md  CLAUDE.md
```

## 15. Tests (fake clock, fake notification service)

- **Planner:** quiet hours across midnight and not; a start inside quiet
  hours; multiple goals (cadence, lead, mentions); snooze, including into
  quiet hours; mute; running and paused sessions; done, then undo; the
  64-limit thinning and timer reserve; a clock moved back and forward; a
  time zone change (planning in another zone); 7 days without opening
  (exact counts per day, nothing on day 8); the final reminder before quiet
  hours and before midnight; master off; a goal not scheduled today; lines
  not repeating.
- **Applier:** only the difference is scheduled or cancelled; stale ids in
  range are cleaned; idempotent when run twice.
- **Actions with `FakeNotificationService`:** start opens the right goal;
  snooze and mute write the DB and re-plan without the UI; double taps; a
  deleted goal; a stale notification for a done goal.
- **Migration** v2 → v3 with data; widgets for the editor section, Crazy sheet,
  settings tiles and permission-denied state; Bangla 200% text.

## 16. Can't be trusted until tested on a real phone

1. Reminders arriving while the app is killed, the screen is locked, or the
   phone is in Doze, and their real delays (DT-R01, R02).
2. Background actions from a killed state: engine start, plugin
   registration in the background isolate, and the DB write (R03–R05).
3. Two connections without "database is locked", and the app noticing a
   background write after the shade closes (R06).
4. `timeoutAfter` keeping exactly one reminder in the tray (all R tests).
5. Reboot restore by the plugin (R10); behaviour after a time zone or date
   change (R11).
6. The 7-day fade in real time, including standby buckets downgrading a
   rarely used app (R12).
7. Kaku large icons on stock Android and One UI (R13).
8. Vendor battery pages and intents (R14, R17).
9. The channel and notification text switching language (R18).
10. Precise-alert revocation cancelling exact alarms, and our re-plan
    afterwards (DT-F05).

Everything in §3–§6 is planner logic and will be covered by unit tests
before any device run.

## 17. Execution order (small local commits, no push)

1. Kaku lines file → you review (other steps continue meanwhile; no wiring).
2. Schema v3, migration, tests.
3. Pure planner, quiet hours, cadence, budget, line picker, tests.
4. Notification service extensions, fake update.
5. Renderer, applier, engine, tests.
6. Background entry, actions, manifest receiver, tests.
7. Coordinator and triggers.
8. Editor reminder section and Crazy preview.
9. Settings tiles, battery help, `MethodChannel`.
10. Kaku large icons and the sulking pose.
11. Debug reminders screen.
12. Approved lines into the ARB files.
13. CLAUDE.md and `docs/device-tests.md` updates.

After every step: `flutter analyze`, `flutter test` (with a watchdog),
`dart run tool/check_file_sizes.dart`. At the end: `flutter build apk --debug`.
Then I stop.

## 18. What I'd do differently from the brief

1. **Tone by time, not by count.** Crazy would burn through count-based
   tiers in an hour and then sulk all evening. Time-based tiers escalate at
   the same human pace for every intensity.
2. **Crazy should come with precise alerts.** Without them, Android won't
   keep a 10-minute promise while the phone sleeps. The preview says so
   and offers the switch.
3. **Paused sessions:** resume reminders after 15 minutes (§3). The brief
   only covers running sessions.
4. **Snooze is stream-wide; mute is per goal** (the lead goal). With one
   combined stream, snoozing one goal while the stream keeps going for
   others wouldn't make sense.
5. **Existing goals:** the v3 default turns reminders on for them (at their
   stored 09:00 / Normal). I'd add a one-time Today notice ("কাকু এখন থেকে
   মনে করিয়ে দেবে") rather than switching them on silently. Your call.
6. **Time zone change while killed** stays a known gap unless you want a
   native receiver (§8).
7. **"Last fired" is derived,** not observed (§13). True delivery times
   would need native code.
8. **Large icon only,** no BigPicture: it's smaller, calmer, and more
   reliable across vendors.

## 19. Decisions

All decided; see §0b.
