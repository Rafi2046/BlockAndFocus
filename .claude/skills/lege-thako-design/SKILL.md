---
name: lege-thako-design
description: The Lege Thako (লেগে থাকো) visual identity, "Kaku" the crow, and its Bangla copy voice. Load it before ANY work in this repo that touches what a user sees, reads or hears - screens, widgets, layouts, theme tokens (colors, type, radii, motion), the debug gallery, empty/error/loading states, sheets, snack bars, ARB/l10n strings in English or Bangla, notification titles and bodies, permission prompts, onboarding, app icon or store text - even for a "small" copy tweak or a one-widget fix.
---

# Lege Thako design: কাকু

**The idea:** a rooftop crow, Kaku (কাকু: crow + the nagging uncle), sits on
your unfinished goal and won't leave until it's done. Once it's done, Kaku goes
quiet and falls asleep. Kaku is cheeky and on your side, never shaming.

**The thing people remember:** the crow perched on the one thing you haven't
done yet, and walking the wire while you focus.

Tokens live in `lib/core/theme/`. Always read them through `context.colors`,
`.spacing`, `.radii`, `.motion`, `.textStyles` and `context.accents`. Never write
hex values in widgets.

## Identity

| Token | Light | Dark | Use |
|---|---|---|---|
| `background` | Concrete `#ECEDE8` | `#101114` | Screens |
| `surface` | `#F8F8F5` | `#1A1C20` | Sheets, nav bar, the rare raised thing |
| `textPrimary` | Soot `#17181C` | `#F1F0EC` | Text, the crow |
| `textMuted` | `#4F6274` | `#8FA3B5` | Secondary text (AA on bg and surface) |
| `signal` / `onSignal` | `#F4D21F` / soot | same | The ONE focal block or action per screen (`FocalBlock`, `AppButtonVariant.signal`), Kaku's beak, the active nav indicator |
| `primary` / `onPrimary` | soot / signal | chalk / soot | Filled buttons and links (never yellow in dark: yellow is `signal` only) |
| `success` | `#1B6E45` | `#5FC48F` | "হয়ে গেছে" text and ticks |
| `danger` / `dangerInk` | crimson | crimson | Destructive only, always with an icon and an explicit label |
| `streak` / `streakInk` | amber `#F5A524` / `#8A4B00` | `#FFB547` / same | Streak only, kept apart from signal yellow |

- **Type:** Anek Bangla SemiCondensed (600/700/800) for headings, numerals
  and Kaku's lines. Hind Siliguri for reading text. Headings wrap at a 1.55
  pitch; the first and last lines keep the font's full height
  (`AppTypography.heightBehavior`), so vowel signs never clip. Don't go
  tighter. Compactness comes from the condensed width.
- **Shape:** corners of 2-4dp (`radii.sm`, `radii.md`), plus a beak-cut corner
  (`BeveledRectangleBorder`, bottom-right) on the focal block only. No pills.
  Sheets get `radii.sheet`.
- **Lines, not boxes:** lists are hairline rules (`borderSubtle`), and a row
  is at least 56dp.
- **Icons:** Material `*_sharp` or `*_outlined`, never `*_rounded`. Goal icons
  use their accent `ink`, either bare or on a 4dp-cornered accent `fill`.
- **Kaku** (`core/widgets/kaku/`): a `CustomPainter`, no image assets. Poses:
  `watching` (default), `shouting` (open beak, use it when something is waiting
  on the user), `proud` (head up, after a completion), `asleep` (all done, rest
  day), `sulking` (turned away, heavy lid: late-day reminders only). Kaku is decorative for screen readers (`ExcludeSemantics`). Its line is
  real text next to it. Kaku always stands on something: the widget ends at
  its feet, so put it right on top of a block or wire, or pass `ledge: true`.
- **Motion:** Kaku bobs once when it appears, pecks when tapped, and hops on a
  completion. Every animation is finite (no repeats, so tests settle) and goes
  through `context.motion.resolve(...)`. With reduce motion on, Kaku holds its
  pose.
- **Focus screen** and the mini session bar always use the dark theme (a
  rooftop at night), whatever the app theme is.
- **Building blocks** (`lib/core/widgets/`): `FocalBlock` (the yellow block,
  which re-themes buttons inside it), `HairlineRow`, `Kaku`, `KakuSays`,
  `KakuWire`, `EmptyState` / `ErrorState` (left-aligned). Nothing floats over
  content: "add goal" is the last row on Today, not a FAB.

### Do

- Make the unfinished goal the loudest thing on Today, with Kaku sitting on it.
- Give finished things less weight: muted text, a small green tick, no box.
- Use signal yellow for exactly one block or button per screen.
- Let Kaku speak where the template used to put an icon (empty states,
  all-done, focus).
- Keep timer digits in fixed-width cells (`TimeDisplay`). Bangla digits are
  proportional.

### Don't

- Don't wrap every item in a card. No cream, no terracotta, no pastel tiles.
- Don't use a centered icon + title + grey text + pill as an empty state.
- Don't put yellow text on light surfaces: yellow is a fill only.
- Don't let Kaku shame, threaten or guilt the user. It teases and it waits.
- Don't animate on a loop, or move Kaku while reduce motion is on.
- Don't use Duolingo-like owls, green, or anyone else's mascot language.

## Layout rules

1. **One focal point per screen.** Before building, name it: Today has the
   goal with a running session, else the first unfinished one (display order
   only, chosen in `TodayBody`); Focus has the digits; an empty state has
   Kaku and its line. Everything else steps down.
2. **Vary the hierarchy.** At least three distinct levels per screen (for
   example: hero 40+, title 20, body 14-16). Don't repeat identical blocks: if
   three things look the same, two of them are too loud.
3. **No card around everything.** Use cards only for things that actually
   float above the page: bottom sheets, the mini session bar, snack bars.
   Group with space and hairlines.
4. **Left-aligned and top-weighted.** Center only the timer digits, and only
   when they're the whole screen.
5. **State changes change the weight.** A goal that's done moves from the
   focal block to a quiet row. All done replaces the focal block with a sleeping Kaku.
6. **Every screen has loading, empty and error states.** Empty and error use
   `EmptyState` / `ErrorState` (left-aligned, with Kaku or an icon), never a bare
   spinner on a blank page after load.

## Copy rules (Bangla first)

Write the Bangla first, as a person would say it out loud, then write English
in the same voice. Never translate English into Bangla.

- **তুমি register** everywhere: করো, দাও, নাও, ঠিক করো. Never করুন / দিন /
  আপনি, or the polite "অনুগ্রহ করে".
- **Verbs over nouns:** "সেভ হলো না", not "সংরক্ষণ করা যায়নি".
- **Banned stiff words:** সম্পন্ন, নির্ধারিত, সংরক্ষণ/সংরক্ষিত, প্রদান,
  নিষ্ক্রিয়, সম্পাদনা, অপ্রত্যাশিত, লক্ষ্য (as UI chrome: use কাজ).
  Everyday loanwords people actually say are fine: সেভ, সেশন, নোটিফিকেশন, টাইমার.
- **Kaku's voice:** short and teasing, a neighbour, not a coach. Kaku speaks in
  the first person ("আমি কিন্তু বসে আছি"). The app's own labels (buttons,
  settings) are plain and use the first-person plural or imperative: "শুরু করি",
  "সেভ করো".
- **Buttons say what happens:** "শুরু করি", "করে ফেলেছি", "কাজটা মুছে ফেলো".
  No "ঠিক আছে" on destructive confirms.
- **Counters use টা/টি naturally:** "৩টার মধ্যে ১টা হলো".
- **Short headlines:** hero type is 40; write it to fit one line where you
  can ("সব হয়ে গেছে।"). When it wraps, the 1.55 pitch keeps it compact.
- **No exclamation spam:** at most one "!" per screen, and only for a real win.
- **English** in the same voice: short, plain, a little cheeky ("I'll leave you
  alone today."). No "we'll help you", no "Oops!".

### Before → after (from this repo's ARB)

| Before | After |
|---|---|
| একটি দৈনিক লক্ষ্য ঠিক করুন, আমরা আপনাকে লেগে থাকতে সাহায্য করব। | রোজ একটা কাজ ঠিক করো। হয়ে না যাওয়া পর্যন্ত আমি মনে করিয়ে দিতে থাকব। |
| এখনও কোনো লক্ষ্য নেই | কিছুই নেই? তাহলে কাকে জ্বালাব? |
| সম্পন্ন করুন | করে ফেলেছি |
| সম্পন্ন | হয়ে গেছে |
| ৩টির মধ্যে ১টি সম্পন্ন | ৩টার মধ্যে ১টা হলো |
| শুরু করুন | শুরু করি |
| সেশনটি শেষ করবেন? | আজ এখানেই থামবে? |
| এ পর্যন্ত ফোকাস করা সময় সংরক্ষিত থাকবে। | এতক্ষণ যা করেছ, সেটা গোনা থাকবে। |
| আজকের সব লক্ষ্য পূরণ! / আপনি লেগে ছিলেন। | সব হয়ে গেছে। / আজ আর জ্বালাব না। কাল আবার আসছি। |
| বিশ্রাম নিন। পরের নির্ধারিত দিনে লক্ষ্যগুলো আবার আসবে। | আজ কোনো কাজ নেই। জিরিয়ে নাও, পরের দিন আবার আসব। |
| সেটিংটি সংরক্ষণ করা যায়নি। | সেটিংটা সেভ হলো না। |
| ফোকাস সম্পন্ন: {goal} | হয়ে গেছে: {goal} |
| আর্কাইভ করুন | তুলে রাখো |
| স্ট্রিক | টানা দিন |

**Notifications (Phase 4 and later):** Kaku speaks, and it starts with "কা!" when it
nags. Name the goal and the minutes, for example: "কা! বই পড়াটা এখনও বাকি, ২০
মিনিট লাগবে।" Lines get firmer later in the day, never ruder. A completion
notification goes quiet: "হয়ে গেছে: বই পড়া। আমি এবার চুপ।"

## Checklist: run it on every screen before calling it done

- [ ] I can name the single focal point, and it's the loudest thing on screen.
- [ ] There are at least three distinct type levels, and no repeated identical blocks.
- [ ] No card wraps something that doesn't float. No pills, no `*_rounded` icons.
- [ ] Signal yellow is used once, as a fill. There's no yellow text on light surfaces.
- [ ] Every new color pair is ≥ 4.5:1 for text and ≥ 3:1 for controls in light
      AND dark, with the ratio commented in the token file.
- [ ] Every tap target is ≥ 48dp, including icon-only actions (with a tooltip
      or semantics label).
- [ ] Animations are finite and go through `motion.resolve`. With "remove
      animations" on, nothing moves.
- [ ] Kaku is excluded from semantics, and its line is real text.
- [ ] Bangla at 2.0× text scale: no overflow, no clipped conjuncts (ক্ষ্ম, স্ত্র).
- [ ] Copy is read aloud in Bangla and sounds like a person: তুমি register, no
      banned words. The English matches the voice.
- [ ] Loading, empty and error states exist and follow the rules above.
- [ ] New shared widgets and their states are in `/debug/gallery`.
- [ ] `flutter analyze`, `flutter test` and `dart run tool/check_file_sizes.dart` are clean.
