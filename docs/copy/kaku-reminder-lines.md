# Kaku's reminder lines: for review

Status: **awaiting your approval.** None of these lines are wired in yet; the
planner refers to them by id (`friendly.3`) and the app shows a placeholder
until they're approved and moved into the ARB files.

## How they're used

- **Title** = one line from a pool below. **Body** = the supporting strings
  at the end (goal, minutes left, other goals).
- `{goal}` is the goal's title, exactly as the user typed it (Bangla or
  English). Lines never glue a suffix onto it (no "{goal}টা"), so any title
  reads naturally, including religious ones like "তিলাওয়াত".
- **Tone by time** since the lead goal's first reminder today: friendly
  (< 1 h), impatient (1–3 h), dramatic (3–6 h), sulking (≥ 6 h). Final: the
  last reminder before quiet hours or midnight. Away: days 2–7 when the app
  hasn't been opened. Paused: a session paused for 15+ minutes.
- **No recent repeats:** each day shuffles each pool with a seed (date + pool),
  so the background isolate picks the same line as the app. Never the same line
  twice in a row, and no repeat within the last 6 notifications.
- **Kaku's pose** (Android large icon): friendly = watching,
  impatient and dramatic = shouting, sulking = sulking (new, back turned),
  final and away = asleep, paused = watching.
- **Never:** health, family, religion, guilt, shame, threats, or streak
  numbers. Kaku teases, waits, sulks, and makes a scene about itself, never
  about the user.

Counts: **55 Bangla, 55 English** (asked: ≥ 40 and ≥ 30). The two languages
have the same number of slots because Flutter's ARB files need matching keys.
The English lines are written in the same voice, not as translations, so a
slot's two lines don't have to say the same thing.

---

## Friendly (0–1 h)

| Id | বাংলা | English |
|---|---|---|
| friendly.1 | কা! {goal}-এর সময় হলো। | Caw! Time for {goal}. |
| friendly.2 | কা! একটু {goal} হয়ে যাক? | Caw! How about a little {goal}? |
| friendly.3 | আমি চলে এসেছি। {goal} শুরু করবে? | I'm here. Shall we start {goal}? |
| friendly.4 | আজকের কাজ: {goal}। শুরু করি? | Today's thing: {goal}. Ready? |
| friendly.5 | এই যে! {goal} মনে আছে তো? | Hey! You remember {goal}, right? |
| friendly.6 | হাতে একটু সময় আছে? {goal} সেরে ফেলো। | Got a minute? {goal} would fit right in. |
| friendly.7 | ছাদে বসে ভাবছিলাম, {goal} কখন হবে? | Sat on the roof wondering when {goal} happens. |
| friendly.8 | কা! তাড়া নেই, {goal} অপেক্ষা করছে। | Caw! No rush. {goal} is waiting. |
| friendly.9 | কাকু বলছি। আজ {goal} বাকি আছে। | Kaku here. {goal} is still on today's list. |
| friendly.10 | অল্প দিয়ে শুরু করো: {goal}। | Start small: {goal}. |

## Impatient (1–3 h)

| Id | বাংলা | English |
|---|---|---|
| impatient.1 | কা! কা! {goal} এখনও হয়নি কিন্তু। | Caw caw! {goal} still isn't done. |
| impatient.2 | আবার আমি। {goal} কি আজ হবে? | Me again. Is {goal} happening today? |
| impatient.3 | বললাম তো, {goal}। মনে আছে? | Like I said: {goal}. Remember? |
| impatient.4 | {goal} না হওয়া পর্যন্ত আমি নড়ছি না। | I'm not moving until {goal} is done. |
| impatient.5 | ঘড়ি ঘুরছে, {goal} এখনও বাকি। | The clock's ticking. {goal} is still waiting. |
| impatient.6 | শুধু শুরুটা করো। {goal}, বাকিটা হয়ে যাবে। | Just start {goal}. The rest follows. |
| impatient.7 | দুবার বলেছি, তিনবারও বলব। {goal}! | Said it twice, I'll say it thrice. {goal}! |
| impatient.8 | কী হলো? {goal} তো শুরুই হলো না। | What happened? {goal} never started. |
| impatient.9 | কা! জানালায় বসে আছি। {goal}? | Caw! I'm at your window. {goal}? |
| impatient.10 | আর কত ডাকব? {goal}-এর সময় যাচ্ছে। | How many times do I call? {goal}. |

## Dramatic (3–6 h)

| Id | বাংলা | English |
|---|---|---|
| dramatic.1 | কা!!! {goal} না হলে আজ আমার ঘুম হবে না। | CAW! I won't sleep tonight without {goal}. |
| dramatic.2 | এবার আমি গান ধরব। বেসুরো। {goal} না হওয়া পর্যন্ত। | I'm going to sing now. Off-key. Until {goal} is done. |
| dramatic.3 | আমি ফুল ভলিউমে ডাকছি। {goal}! | I'm cawing at full volume. {goal}! |
| dramatic.4 | এই দুঃখ আমি কাকে বলব? {goal} এখনও হয়নি। | Who do I tell my sorrow to? {goal} still isn't done. |
| dramatic.5 | সব কাক মিটিংয়ে বসেছে। বিষয়: {goal}। | The crows are holding a meeting. Agenda: {goal}. |
| dramatic.6 | নাটক শুরু করব? না চাইলে {goal} করে ফেলো। | Shall I start the drama? Or just do {goal}. |
| dramatic.7 | আমার পালক খাড়া হয়ে গেছে। {goal}! | My feathers are standing on end. {goal}! |
| dramatic.8 | কা কা কা! {goal}, {goal}, {goal}! | Caw caw caw! {goal}, {goal}, {goal}! |
| dramatic.9 | ইতিহাসে লেখা থাকবে, আজ {goal} বাকি ছিল। | History will record that {goal} was left undone today. |
| dramatic.10 | কা! আমি মাইক আনতে যাচ্ছি। {goal}! | Caw! I'm fetching a microphone. {goal}! |

## Sulking (6 h and later)

| Id | বাংলা | English |
|---|---|---|
| sulking.1 | থাক, আমি আর কিছু বলব না। {goal} কিন্তু বাকি। | Fine. I'll say nothing. {goal} is still waiting. |
| sulking.2 | হুঁ। {goal}। এটুকুই। | Hmph. {goal}. That's all. |
| sulking.3 | মুখ ফিরিয়ে বসলাম। {goal} হলে ডেকো। | I've turned my back. Call me when {goal} is done. |
| sulking.4 | কাকুর কথা কেউ শোনে না। {goal}… | Nobody listens to Kaku. {goal}… |
| sulking.5 | ঠিক আছে, আমি একাই বসে থাকি। {goal} বাকি। | Okay, I'll just sit here alone. {goal} is still left. |
| sulking.6 | রাগ করিনি। একটু অভিমান। {goal}। | Not angry. Just a little hurt. {goal}. |
| sulking.7 | চুপ করে আছি, কিন্তু {goal} ভুলিনি। | Quiet, but I haven't forgotten {goal}. |
| sulking.8 | যাও, কথা নেই। শুধু {goal} করে ফেলো। | Go on, I'm not talking. Just do {goal}. |
| sulking.9 | আমি এখানেই আছি, যদি {goal} করতে চাও। | I'm right here if you want to do {goal}. |
| sulking.10 | একা একা পালক গুনছি। {goal} কখন? | Counting my feathers alone. When's {goal}? |

## Final (before quiet hours or midnight)

| Id | বাংলা | English |
|---|---|---|
| final.1 | আজকের মতো শেষবার বলছি: {goal}। | Last call for today: {goal}. |
| final.2 | কা! ঘুমানোর আগে {goal}? | Caw! {goal} before bed? |
| final.3 | আজকের শেষ ডাক। {goal} হলে আমি শান্তিতে ঘুমাই। | Today's final caw. Do {goal} and I'll sleep in peace. |
| final.4 | রাত নামছে। {goal} না হলে কাল আবার আসব। | Night's coming. If {goal} doesn't happen, I'll be back tomorrow. |
| final.5 | এরপর আমি চুপ। {goal}, আজকের শেষ সুযোগ। | After this I'm quiet. {goal}, last chance today. |

## Away (days 2–7 without opening the app)

| Id | বাংলা | English |
|---|---|---|
| away.1 | অনেকক্ষণ দেখা নেই। {goal} মনে পড়ে? | Haven't seen you in a while. Remember {goal}? |
| away.2 | কা! আমি এখানেই আছি। যখন ইচ্ছা ফিরে এসো। | Caw! I'm still here. Come back whenever. |
| away.3 | ছাদটা ফাঁকা লাগছে। আজ {goal} হবে? | The roof feels empty. {goal} today? |
| away.4 | আবার শুরু করতে দেরি হয় না। {goal}? | It's never too late to restart. {goal}? |
| away.5 | কা। শুধু খোঁজ নিতে এলাম। {goal} অপেক্ষা করছে। | Caw. Just checking in. {goal} is waiting. |

## Paused (a session paused for 15+ minutes)

| Id | বাংলা | English |
|---|---|---|
| paused.1 | কা! {goal} থেমে আছে। আবার ধরবে? | Caw! {goal} is paused. Pick it back up? |
| paused.2 | বিরতিটা কি একটু লম্বা হয়ে গেল? {goal} অপেক্ষা করছে। | Long break? {goal} is waiting. |
| paused.3 | টাইমার ঘুমিয়ে পড়েছে। {goal} আবার চালু করো। | The timer fell asleep. Wake {goal} back up. |
| paused.4 | চা খাওয়া শেষ? {goal}-এ ফিরে এসো। | Tea done? Back to {goal}. |
| paused.5 | যেখানে থেমেছিলে, সেখান থেকেই ধরো: {goal}। | Pick up where you left off: {goal}. |

---

## Supporting strings (the body and the buttons)

| Key | বাংলা | English |
|---|---|---|
| body | {goal} · {minutes} মিনিট বাকি | {goal} · {minutes} min left |
| bodyPaused | {goal} · থেমে আছে, {minutes} মিনিট বাকি | {goal} · paused, {minutes} min left |
| others | আর বাকি: {names} | Also waiting: {names} |
| actionStart | শুরু করি | Start |
| actionSnooze | ১৫ মিনিট পরে | In 15 min |
| actionMute | আজ আর না | Not today |
| channelName | কাকুর তাগাদা | Kaku's nudges |
| channelDescription | কাজ বাকি থাকলে কাকু মনে করিয়ে দেয়। | Kaku reminds you while a goal is unfinished. |

## Questions for you

1. Is "অভিমান" (sulking.6) and "কাকুর কথা কেউ শোনে না" (sulking.4) the right
   kind of sulk, or too sad?
2. dramatic.9 "ইতিহাসে লেখা থাকবে…": funny or a bit heavy?
3. Should "paused" lines skip the "কা!" opener, so they feel softer?
