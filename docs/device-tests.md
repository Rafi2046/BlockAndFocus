# Device tests

Tests that only a real phone can answer. Widget tests and the planner's unit
tests can't: they don't sleep, Doze, get killed, reboot, or run a vendor's
battery manager.

**Rules**

- Status is one of `NOT TESTED`, `PASSED`, `FAILED`, `BLOCKED`.
- Never mark a test `PASSED` without a real device result. A passing widget
  test, emulator run, or "should work" is not a result.
- Record the device (model, Android version, One UI / HyperOS / ColorOS /
  Funtouch version), build (debug/release, commit), date, and measured delays.
- Ask before rebooting the phone or changing its date, time or time zone.
- Debug builds have a "Fast intervals" switch on `/debug/reminders` (Phase 4).
  Use it only where a test says so. Doze tests must use real intervals,
  because Android stretches short alarms in Doze, and that stretching is
  exactly what's being measured.

Result template, to paste under a test:

```
Result: PASSED / FAILED  ·  Device: Galaxy A54, Android 15, One UI 7
Build: debug @ <commit>  ·  Date: 2027-01-05
Measured: expected 10:00, arrived 10:07 (+7 min)
Notes:
```

---

## Phase 3: focus timer

### DT-F01 Screen locked through a session's end
- **Steps:** Start a 1-minute goal (or set a goal to 1 minute). Lock the screen
  at once and leave the phone still for 10 minutes. Unlock and open the app.
- **Expected:** The "time's up" notification arrived while locked (inexact:
  within a few minutes). Opening the app shows the session complete, the day
  done, and the celebration once.
- **Record:** Scheduled end vs arrival time.
- **Status:** NOT TESTED

### DT-F02 Screen locked for an hour during a long session
- **Steps:** Start a 45-minute session, lock, leave the phone still (unplugged)
  for 60 minutes, unlock.
- **Expected:** One notification near minute 45; the app shows the session
  complete, credited 45 minutes, `completed_at` at the target instant (not at
  unlock).
- **Record:** Arrival delay; whether Doze deferred it.
- **Status:** NOT TESTED

### DT-F03 App killed during a session
- **Steps:** Start a 2-minute session, swipe the app away from Recents, wait 5
  minutes.
- **Expected:** The notification arrives. Tapping it opens the finished
  session.
- **Status:** NOT TESTED

### DT-F04 Notification tap from a killed state (release build)
- **Steps:** Release APK. Start a session, kill the app, wait for the alert,
  tap it.
- **Expected:** The app opens straight to that session (`focus:<id>`), not
  just Today. Release-mode intent verification doesn't block it.
- **Status:** NOT TESTED

### DT-F05 Exact alerts toggle
- **Steps:** Android 13+. Settings → "একদম ঠিক সময়ে জানাও" → allow in the
  system page → back. Start a 2-minute session, lock.
- **Expected:** The tile shows allowed; the alert arrives within ~1 minute.
  Revoke the permission in system settings, then reopen the app: the tile
  shows not allowed and the alert is rescheduled inexactly (no lost alert).
- **Status:** NOT TESTED

### DT-F06 Notification permission asked once, in context
- **Steps:** Fresh install. Tap Start on a goal.
- **Expected:** Our explanation sheet, then the system prompt, once. Deny:
  the timer still runs. Start again later: no second prompt.
- **Status:** NOT TESTED

### DT-F07 Clock jump while the focus screen is open
- **Ask first.** Change the phone's time forward 10 minutes while a session
  runs on screen.
- **Expected:** The countdown doesn't jump; elapsed time stays real.
- **Status:** NOT TESTED

### DT-F08 Paused session left overnight
- **Ask first** (needs a date change, or a real overnight wait).
- **Steps:** Pause a session in the evening, return after midnight.
- **Expected:** A pause over 30 minutes across midnight is ended; time is
  credited to the day it started.
- **Status:** NOT TESTED

### DT-F09 Channel name follows the app language
- **Steps:** Schedule a timer in Bangla, then English; open Android's
  notification settings for the app.
- **Expected:** The timer channel shows "ফোকাস টাইমার" / "Focus timer" in the
  language last used.
- **Status:** NOT TESTED

### DT-F10 Status-bar icon
- **Expected:** The monochrome `ic_stat_focus` shows correctly (not a white
  square) in the status bar and the shade, light and dark.
- **Status:** NOT TESTED

### DT-F11 Celebration haptic
- **Expected:** One firm haptic and the sparks when a session completes in
  the foreground; none when reopening an already celebrated session.
- **Status:** NOT TESTED

---

## Design pass (Kaku)

### DT-D01 Bangla and English, light and dark, large text
- **Steps:** System font size 1.3× and the largest (≈2.0×). Visit Today (with
  goals, empty, all done), Focus, the editor, Settings, in both languages and
  both themes.
- **Expected:** No clipped conjuncts in headings or Kaku's bubble (ক্ষ্ম,
  স্ত্র, উজ্জ্বল), no overflow stripes, nothing cut off.
- **Status:** NOT TESTED

### DT-D02 Remove animations
- **Steps:** Developer options or Accessibility → remove animations. Open
  Today, tap Kaku, complete a session.
- **Expected:** Kaku never moves; no sparks; the haptic still plays.
- **Status:** NOT TESTED

### DT-D03 TalkBack
- **Expected:** Kaku is skipped; its speech is read. Row icon buttons say
  "শুরু করি" / "করে ফেলেছি". The focal progress bar reads a percentage. The
  timer reads "N মিনিট বাকি" at most once a minute.
- **Status:** NOT TESTED

### DT-D04 Timer digits in Bangla
- **Expected:** The focus digits never shift sideways as seconds change.
- **Status:** NOT TESTED

### DT-D05 Focus screen status bar
- **Expected:** Light status-bar icons on the dark focus screen in light app
  theme; normal icons again after leaving.
- **Status:** NOT TESTED

### DT-D06 "শুরু করি" renders correctly
- **Why:** The source text is "শুরু করি"; "শুরুরি" was reported. Rule out a
  font-shaping or rendering problem with Anek Bangla on the device.
- **Steps:** Look at the focal Start button and the gallery's buttons, in
  Bangla, light and dark, normal and large text. Screenshot if wrong.
- **Expected:** Exactly "শুরু করি", with the space and both words.
- **Status:** NOT TESTED

### DT-D07 Today with several goals and a running session
- **Steps:** 4 goals, start a session on one, go back to Today.
- **Expected:** All rows reachable by scrolling; nothing hidden behind the
  mini bar; "কাজ যোগ করো" is the last row.
- **Status:** NOT TESTED

### DT-D08 Dark mode surfaces
- **Expected:** Sheets, nav bar, mini bar and rows separate by tone and
  hairlines; nothing disappears into the background.
- **Status:** NOT TESTED

### DT-D09 Kaku tap
- **Expected:** One peck per tap; no repeating motion afterwards.
- **Status:** NOT TESTED

---

## Phase 4: reminders (planned; feature not built yet)

These entries describe the planned behaviour, so testing can start the
moment it lands. Expected results may be refined when the code exists.

### DT-R01 Reminder arrives with the app killed
- **Steps:** Goal with reminders at Normal, start time 2 minutes from now (or
  Fast intervals on). Kill the app.
- **Expected:** First reminder near the start time; later ones at the cadence.
  One notification in the tray at a time.
- **Record:** Each scheduled vs arrival time.
- **Status:** NOT TESTED

### DT-R02 Screen locked for an hour, each intensity
- **Real intervals.** Three runs (or three goals on three days): Gentle,
  Normal, Crazy. Lock, unplug, leave still for 60 minutes.
- **Expected:** Reminders arrive late but none are lost or duplicated;
  record each delay. Repeat Crazy with exact alerts allowed.
- **Record:** Table of scheduled vs arrived, with and without exact alerts.
- **Status:** NOT TESTED

### DT-R03 "শুরু করি" from a killed state
- **Expected:** The app opens on that goal's focus session, which is running.
  If another session runs: the conflict sheet.
- **Record:** Time from tap to focus screen.
- **Status:** NOT TESTED

### DT-R04 "১৫ মিনিট পরে" from a killed state
- **Expected:** The app does not open; the notification disappears; the next
  reminder comes ~15 minutes later (Fast: ~1 minute); the cadence continues
  from there.
- **Record:** Actual snooze delay.
- **Status:** NOT TESTED

### DT-R05 "আজ আর না" from a killed state
- **Expected:** The app does not open; that goal is never mentioned again
  today; other goals keep reminding; it is not marked done; tomorrow it
  reminds as normal.
- **Status:** NOT TESTED

### DT-R06 Action while the app is open
- **Steps:** Open Today, pull the shade, tap "আজ আর না" / "১৫ মিনিট পরে".
- **Expected:** Works the same; no "database is locked" error; Today reflects
  the change after returning to the app.
- **Status:** NOT TESTED

### DT-R07 No reminder after completion
- **Steps:** Complete a goal (timer and, separately, "করে ফেলেছি") just before
  a scheduled reminder. Kill the app.
- **Expected:** No reminder for it afterwards; if others remain, they no longer
  mention it.
- **Status:** NOT TESTED

### DT-R08 No reminders during a running session
- **Expected:** Silence while a session runs (locked or not); reminders resume
  if it's ended early.
- **Status:** NOT TESTED

### DT-R09 Quiet hours and the final reminder
- **Steps:** Set quiet hours to start 20 minutes from now.
- **Expected:** One final reminder shortly before quiet hours; nothing during
  them; reminders resume when they end (if the day isn't over).
- **Status:** NOT TESTED

### DT-R10 Reboot
- **Ask first.** Schedule reminders, reboot, don't open the app.
- **Expected:** Reminders still arrive (restored by the plugin's boot
  receiver).
- **Status:** NOT TESTED

### DT-R11 Date or time zone change
- **Ask first.**
- **Expected:** With the app killed, scheduled reminders keep their original
  instants (a known limit). After opening the app, the schedule is rebuilt for
  the new local time.
- **Status:** NOT TESTED

### DT-R12 Seven days without opening the app
- **Real time, or ask first before changing the date.**
- **Expected:** Reminders thin out day by day as planned (see the Phase 4
  plan) and stop after day 7.
- **Status:** NOT TESTED

### DT-R13 Notification image (Kaku)
- **Expected:** Kaku's pose shows as the large icon, sharp, in light and dark
  shades, on stock Android and One UI. If unreliable, the plan drops it.
- **Status:** NOT TESTED

### DT-R14 Battery help links
- **Per vendor (Samsung, Xiaomi, Oppo, Vivo, as available).**
- **Expected:** Each button opens the right system page or a sensible
  fallback; never crashes. Note which pages are reachable.
- **Status:** NOT TESTED

### DT-R15 Permission denied state
- **Steps:** Deny notifications in system settings.
- **Expected:** Settings and the editor show a calm explanation with a button
  to the system page; nothing nags; the timer still works.
- **Status:** NOT TESTED

### DT-R16 Test notification
- **Expected:** Arrives at once with the actions; each action behaves as
  above.
- **Status:** NOT TESTED

### DT-R17 Samsung "Sleeping apps"
- **Steps:** Put the app in One UI's Sleeping apps / Deep sleeping apps; repeat
  DT-R01.
- **Expected:** Record what happens (likely: reminders stop). The battery help
  screen explains how to undo it.
- **Status:** NOT TESTED

### DT-R18 Language change
- **Expected:** After switching language, pending reminders and the channel
  name use the new language.
- **Status:** NOT TESTED
