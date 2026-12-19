# Changelog

Notable changes to this setup, in human terms — what changed, why, and what broke
along the way. Newest first. Version markers (`## vX.Y.Z`) mark release
boundaries on top of the dated entries -- see `docs/VERSIONING.md` for the
full branch/release process.

## 2026-12-19 (the dock comes from Alaṅkāra)

- **Vayu's dock is Alaṅkāra's** (github.com/Theyashsawarkar/alankara, our UI/UX component library): `assets/alankara/` holds a pinned v0.1.1 (`alankara sync . --to assets/alankara --check`), and `home.js`/`home.css` keep only the page's own parts. Same motion as the portfolio: the white capsule always travels from where it was (Home is a place too), the logo is round, Home looks the same current or hovered, a tab click glides the page. Every tool site's builder copies these files.
- **`dock-check URL`** checks a site's dock in a real browser (the parts, the capsule travelling, Home's look, click glides, reduced motion, no script); it runs Alaṅkāra's `tests/dock-check.cjs`.
- `xdg/.config/mimeapps.list` back to the repo's rule (Zen for every link): a browser had rewritten it (Chrome for `about:` and unknown links).

## 2026-12-19 (Dhanvantari, the health tracker; user services get the full PATH)

- **Dhanvantari** (धन्वन्तरि, github.com/Theyashsawarkar/dhanvantari, a Vyom tool via
  kosha): follows the journal (no polling) for failed units, crash loops, coredumps and
  new errors in any tool's log; sweeps 10 min after login and every 6 h (vayu-verify,
  kosha doctor, disk, Docker, caches, idle memory, each tool's error trend). It tells
  you only about what's new or worse, with Fix / Ignore / Details; a fix runs only after
  you approve its commands in dvarapala. Bar: `custom/dhanvantari`, a dot only while
  something is out of place (signal 18; 9 is Caps Lock's, set in the new `dhanvantari`
  stow package); `dhanvantari-watch.service` is in sway-session's UNITS; agents get
  `dhanvantari mcp` through vishvakarma.
- **User services had a bare PATH**: sway-session.sh's `dbus-update-activation-environment
  --all` pushed sway's PATH (greetd's bare one) over environment.d's, so services couldn't
  find `~/.local/bin` or Homebrew's `gh`. It now takes environment.d's PATH first, which
  also has Homebrew's prefix now (docs/TROUBLESHOOTING.md, "Services: ...").
- **Sārathi is off** for now (your call): its units are disabled, `sarathi-pg` no longer
  restarts with Docker, and `vishvakarma off sarathi` took it from every agent.
- **Disk:** 97.4 GB of untagged Docker images, the yay build cache (5.8 GB) and pacman's
  cache down to two versions (1.9 GB) removed: 84% → 62% full.

## 2026-12-19 (the new logo on the boot splash; a health check's fixes)

- **The boot and reboot splash shows the new Vayu logo**: the two glass triangles
  weave themselves in, the smoke core settles and यं rises (the motion of
  `assets/logo/vayu-logo-animated.svg`, 2.5 s), then a soft light circles the
  triangles until the login screen. `splash/make-frames.py` now reads
  `assets/logo/vayu-logo.svg`, so the splash can't drift from the logo again;
  the old hairline-capitals `splash/logo.svg` is gone. The shutdown hold (2.6 s)
  still covers the intro.
- **`vayu-verify` was failing 96 checks, mostly false**: `tour/` (the recording
  kit) was treated as a stow package (36 "LINK" lines); `dotfiles-stow-packages`
  now skips it. Eleven links made by hand as absolute paths (ekatva scripts,
  service drop-ins, darshan's desktop file) are now stow's relative ones. And
  kosha's section printed every healthy tool as a failure once any tool had a
  finding: it now lists one line per finding. 96 failures -> 6 (tools with
  local work in progress, left alone).
- **I/O scheduler rule** matched partitions too (`sd[a-z]*` caught `sda1`), which
  logged an error at every boot; it now applies to whole disks only.
- **`ls`/`ll`** broke on any path: eza's `--icons` now takes an optional value
  and swallowed the path. They use `--icons=auto`.
- Outside this repo, same day: Sārathi's unit starts its `sarathi-pg` container
  first (Docker is socket-activated, so the database came up only when something
  else touched Docker: Sārathi crash-looped for two hours after boot), and Kīrti's
  reach reader no longer crashes on a lone "." in an X label.

## 2026-12-19 (the design flow: shilpa and five design plugins)

- **Design plugins for Claude Code**: Hallmark (themes and `sloplint`), unslop (the
  audit, with its canon client's dependencies in the plugin's data folder), Astryx
  (Meta's design system; its CLI installed globally) and 21st (the 21st.dev MCP, which
  asks you to sign in on first use) come from their own marketplaces; Hairline's two
  skills sit in `~/.config/vishvakarma/skills` so every agent has them.
- **`shilpa`**, a skill of yours in vishvakarma, runs every design job through them in
  one order (pick the lane, build, gate, preview), and the global CLAUDE.md now says to
  load it. Where a plugin's rule fights a house rule (unslop wants motion under 300 ms,
  Vayu's navigation glides for 1 s), the house wins and the project's DESIGN.md records
  the decision so the audit stops flagging it.
- **More skills and plugins, the same day**: antialgorithm, Scrolltide AI Studio, Visualize,
  the cartoon-short and captions skills, MongoDB's, Callstack's React Native and Vercel's React
  and interface-guideline skills, and diagram-design, kept as git clones in
  `~/.local/share/skill-sources` and linked into vishvakarma (so every agent has them, and
  `git pull` updates them); plugins ponytail, Google's Elephant-Goldfish (EGM) and five Trail of
  Bits security reviews; Agent-Reach (read-only web, YouTube and GitHub reading) through uv.
- **Two new skills of ours**: `vega`, 31 speed practices in a measure-first order with a code
  scanner, and `vidhi`, an audit for six legal risks (age gate, fonts, session replay, marketing
  email, renewal terms, DMCA agent) with a scanner and the law behind each. The global
  CLAUDE.md now asks for both.
- **The agent setup is declared and in git** (vishvakarma 0.19, its ADRs 9-11): every
  third-party skill, plugin, server, pack and setting lives in `~/.config/vishvakarma/stack.toml`
  (a private repo, `vishvakarma-stack`) with sources pinned in `stack.lock`; Expo, MongoDB,
  React Native and the video skills come on only in projects that use them (`vishvakarma use`).
  Claude Code's hooks moved from `claude-hooks-install.sh` (retired) into a vishvakarma fragment,
  `claude/.local/share/vishvakarma.d/dotfiles.toml`, so one program writes `settings.json`; that
  folder is a real directory (`STOW_REAL_DIRS`) because other tools drop fragments there too.
- **The global CLAUDE.md went from 15.2 KB to 3.6 KB**: one line per rule, the detail in the
  skills that use it (Kīrti's rules in the `kirti` skill, the house design rules in shilpa's
  `references/house-rules.md`). Always-on skill descriptions went from ≈ 14k to ≈ 7.7k tokens;
  the Astryx plugin (a 758 MB clone for one skill, installed twice) and 21st's eight extra
  skills were dropped.

## 2026-12-18 (the last tours: Sārathi, sutradhar, ekatva and Vāgdevī)

- **Every Vayu site now has its tour**: Sārathi (a made-up day, the money page, the gym's
  exercise library), sutradhar (an agent books a table in a made-up cafe and hands you the
  card number), and the phone apps, ekatva and Vāgdevī, filmed in a headless Android
  emulator on the host GPU (software GL had been too slow) and shown as a phone standing
  on the wallpaper (`fakes/phone-scene.py`). vyakarana's tour lost its quiet gaps (56 s →
  34 s), and vinyasa's now shows h / l moving through the theme cards.
- **Sārathi's demo can't reach anything else**: its throwaway Postgres takes a port Docker
  picks (a fixed one was once taken by another project's test database) and the scene
  stops if the demo didn't start. The gym chapter opens the Exercises tab (`#library`).
- **sutradhar's demo no longer stalls**: the card-number handoff showed the notification
  through a real `notify-send --wait` that waited for a click forever; now only its text
  is shown. The agent's tab is brought to the front, and the user's own tab is a made-up
  note instead of a blank page.
- **ekatva's phone recorder** taps by label (the app's layout had moved since the
  screenshots), confirms the pairing on the phone and answers its PIN prompt, unlocks the
  lock screen when it stays, and waits for screenrecord to finish its file. Its made-up
  laptop gets stand-in `loginctl` and `journalctl` and an answering compositor socket:
  without them the phone's desktop card showed this machine's real sway log lines.

## 2026-12-18 (a tour video on every tool's site)

- **Thirty more tools have their tour**: every panel (dvara, ganit, smriti, bhava, tarang,
  setu, patra, akashvani, mudra, urja, vishram, darpana, and vyom as a montage) and app
  (kosha, nāda, drishya, darshan, sangam, narada, pattan, nauka, dvarapala, pramana,
  vesha, vishvakarma, pranali, varna, vinyasa, vyakarana, Kīrti) now opens its site with
  a short video, recorded headless on made-up data. The kit gains their scenes, the
  shared `scenes/lib.sh`, and fakes for what they need (a sandboxed Docker, a demo site
  for sutradhar, an isolated Sārathi on a throwaway Postgres, an emulator recorder).
- **Short takes don't break the cut**: the camera and the composer pad a take that ends
  early instead of failing, and `record.sh` makes a new scene's `out` folder. Demo videos,
  PDFs and pictures stay on disk, out of git.
- Still to film: Sārathi and sutradhar (their takes were cut off by a memory shortage),
  and the phone apps (ekatva, Vāgdevī), which need hardware graphics in the emulator.

## 2026-12-17 (raga, doot and vaikhari retired from Vayu)

- **Three tools leave Vayu**, each because something better was built since: raga
  (YouTube search into MPD or mpv) for nāda, which plays YouTube Music, and drishya,
  which plays YouTube videos; doot (the phone through KDE Connect) for ekatva and
  darpana; vaikhari (posting to X and LinkedIn from the terminal) for Kīrti, which
  writes and schedules the posts itself. raga is out of `KOSHA_PACKAGES` and the home
  page's tool grid. Their sites and repos stay, for anyone who still wants them: each
  site now opens with a note saying what replaced it, and its button leads there.

## 2026-12-16 (the tour's thumbnail and replay; a caret only where you type)

- **The tour shows its thumbnail** before it plays and again when it ends, the big
  button then a replay; its frame has a light hairline drawn over the picture, so the
  edge holds on dark and bright frames. The desktop in it is a floating screen, inset
  with its own rounded corners over its blurred wallpaper, so the page's rounded frame
  never cuts into the bar or a window; the opening and closing cards sit on that same
  blurred desktop, and the read-only Neovim in it shows no cursor.
- **The home page enters like the portfolio**: it waits for its fonts (at most 1.2 s) so
  nothing jumps when they swap in, then the verse rises out of a blur word by word (whole
  words, so conjuncts stay joined), the rest fades up after it and the dock rises last.
- **The lock can't die with a panel** (`vayu-lock`): locking from kendra or the power menu
  put swaylock inside `vyom.service`, so restarting Vyom killed the lock and left sway's
  solid red screen (still locked, nothing to unlock with). The lock now runs in its own
  systemd scope; if the scope can't be made it locks directly, so a lock never fails to
  happen. Troubleshooting has "Lock: the whole screen turns solid red".
- **A caret only where you can type** is now a global rule (`claude/.claude/CLAUDE.md`):
  the home page hides the caret everywhere but real fields (`caret-color`), so a stray
  one no longer blinks in the verse.

## 2026-12-15 (a new home page and a logo from Vāyu's own maṇḍala)

- **A new logo.** Vāyu's six-cornered maṇḍala with his seed syllable यं at its
  heart, the way the Ṣaṭ-cakra-nirūpaṇa describes the air element (hexagonal,
  smoke-coloured, yaṃ above it); its two triangles are woven over and under,
  and it weaves itself in when the page opens. यं is drawn as outlines, so no
  file needs a font. `assets/logo/`: the logo, the animated one, an app icon in
  a glass tile, and a favicon that keeps a bindu instead of यं (yaṃ can't be
  read at 16 px).
- **A new home page** (`index.html`, `assets/home.css`, `assets/home.js`). The
  verse is the first thing you see, with the logo's wind line under it; the
  portfolio's bottom dock replaces the top bar; the screenshots are gone and a
  70-second tour of the desktop takes their place, with a title for each part: recorded in a
  private headless sway on demo data only (made-up networks, devices and music), on Hubble's
  M82, the galaxy with a wind (credited on its last card), with a soft score made for it in
  code (wind, a pad, a plucked line, a quiet pulse). AV1 and H.264 (8.2 and 8.6 MB), loaded
  only when it comes into view, its poster saying what Vayu is; the controls (chapters on the
  track, sound, full screen) show only while the pointer is over the bottom of the video.
- **Install** is two cards, Stable and Nightly, each with its live version; the
  line follows the one you choose, then a checklist of what it needs, what it does
  and what to do if a step fails. **Read more** is a bento that shows each page
  before you open it; the Changelog tile reads the newest entry from this file.
- **Faster.** The old page fetched all six screenshots on every visit (1.34 MB);
  now nothing heavy loads until you press play. Google Fonts (a render-blocking
  stylesheet from another server) is replaced by fonts served with the site, the
  Devanagari one cut to the letters the page uses (184 KB to 43 KB). Five
  scripts became one, deferred. No more live blur inside the page, only on the
  dock, which ends the Firefox/Zen flicker there.
- **A breeze of dots** behind the whole page replaces the swept lines: a quiet grid of
  dots that a breeze crosses every few seconds, lifting the dots it passes (after a dot
  field moved by a slow wave, jorge.saldivar.co). Under text the dots dim to a third, so
  they never fight what you read. One canvas, at most 30 frames a second, only while
  the tab is open, and still with reduced motion.
- **A sign-off instead of a footer bar**, as on the blog: "— Yash" in serif italic, a
  short note, then the licence line and GitHub, Releases and Report a problem as glass
  spheres that open their names. The panels are now solid, so the dots show only on the
  page around them.
- The docs pages still use the old look (`assets/style.css`); they move next.

## 2026-12-14 (Kīrti: one story, one burst)

- **A new rule for agents** (global `CLAUDE.md`, Kīrti section): every story goes out
  as its blog post (09:00), then its X post (09:01), then its LinkedIn post (09:02),
  the same day, the posts linking the blog. A blog post one day and its posts days
  later had happened (a blog live on 10 Dec, its posts due on the 18th). Kīrti 0.18.0
  enforces it: no blog post, no slot; moving one version moves the story.
  Then: everything goes out from the sites' own schedulers (`kirti sync`), so
  the laptop can be off, and every story gets its own good-looking cover
  (also a rule now).

## 2026-12-10 (navbars and buttons follow the portfolio; an anti-slop design skill)

- **A new rule for agents** (global `CLAUDE.md`): every site and web app's navigation
  is the portfolio's bottom dock (icon tabs, the current page named, names sliding out
  on hover, the gliding lens) and its buttons; inside a page, glass is tinted, never
  live-blurred, and nothing animates under a blur, because that made Firefox/Zen
  flicker. Agents load the anti-AI-slop design skills before designing a screen.
  Dashboards and admin apps with many pages keep the classic left pane: tried
  as a dock on Sambandh's dashboard, it looked wrong.
- **impeccable** (github.com/pbakaus/impeccable, Apache-2.0) is now one of the user's
  vishvakarma skills (`~/.config/vishvakarma/skills/impeccable`, source noted in its
  `SOURCE.txt`), so every agent has it. taste-skill was looked at and left out: it
  runs its own checker on every session's stop and its house style (stock photos,
  shader scenes) fights the Spatial look.

## 2026-12-10 (click to focus, a red do-not-disturb bell, no line under the clock)

- **A window takes the focus when you click it**, not when the pointer
  passes over it (`focus_follows_mouse no` in sway's config). Moving the
  mouse no longer pulls the keyboard away from the window you're typing in.
- **The bell is red in do not disturb.** The Spatial pass had made it
  `@overlay0`, which read as an empty spot in the clock capsule; red is the
  meaning colour for "you've turned something off" (style.css).
- **The thin red line under the clock is gone**: an urgent popup closed
  before its slide-in finished stayed in akashvani's popup window as a 1 px
  sliver. Fixed in akashvani v0.9.2.

## 2026-12-07 (the site moves to AWS)

- **vayu.theyashsawarkar.dev is served from AWS** (S3 + CloudFront in the
  personal account) instead of GitHub Pages, like every other
  theyashsawarkar.dev site. `.github/workflows/site-aws.yml` builds the same
  Jekyll site on each push to development and uploads it; the role comes
  from GitHub OIDC (no keys). `_config.yml` is still the Jekyll config.

## 2026-12-07 (two AWS accounts)

- **Agents name the AWS account on every call** (global `CLAUDE.md`):
  profiles `work` and `personal`, picked by folder like git (`personal`
  under `~/personal` and `~/dotfiles`). The shell side (`awsp`, `awslogin`,
  the folder hook) lives in the machine-local `~/.zshrc.local`, since the
  profiles name real accounts.

## 2026-12-01 (Gradle builds stay small)

- **A Gradle build takes at most a 3 GB heap and 2 workers** (`gradle`
  package, `~/.gradle/gradle.properties`, which overrides a project's own).
  A Flutter app's template asks for `-Xmx8G -XX:MaxMetaspaceSize=4G`; on
  a 16 GB laptop an APK build pushed the desktop into swap. The Kotlin
  compile daemon gets 1 GB. A project that really needs more: raise it here
  (Troubleshooting, "Builds: Gradle fails with Java heap space").

## 2026-11-30 (talk to Sārathi)

- **Super+t talks to Sārathi** (hold to speak): the press opens its Vyom
  popup already listening, letting go sends what you said, and the answer is
  spoken and shown. A quick tap keeps it listening hands-free (the key again
  or Enter sends, Esc drops it). Two sway bindings, `--no-repeat` on the
  press and `--release` on the key-up; when Super goes up before the T the
  release binding can't match, so the popup takes that key-up itself. The
  popup lives in Sārathi's repo (`apps/vyom`, linked into Vyom's plugins).
- **keybind-search shows a `--release` binding as its own key**
  (`Super+t (release)`), so a key's press and release can each be bound
  without `--check` calling it bound twice; "talk" is a known verb.

## 2026-11-28 (the bar's icons in colour, sliders out of the way, btop toggles)

- **The bar's device icons have colour** (cool half of the theme only, so
  red, yellow, green and peach still stand out as meaning): Wi-Fi teal,
  Bluetooth blue, volume lavender (`bar-volume`; blue still means a
  Bluetooth output), brightness sky, battery green while healthy, the phone
  link (ekatva) mauve while linked (a late white rule in style.css had hidden
  its green). Theme names
  in `config.varna`, so they follow a varna theme switch. The volume and
  brightness sliders (akashvani's `style.css`) use the same colours.
- **The sliders show at the bottom centre** (`osd_position`, was top right),
  so the volume capsule's tooltip never covers them.
- **The brightness capsule shows the hand cursor** like volume (`"cursor":
  true`: waybar only shows it on modules with a click, and it only scrolls).
- **Jyoti stays at the level you set, and the bar shows it.** The capsule
  read Nandādīpa from `~/.local/state/jyoti/enabled`, which a headless test
  run with the real home deleted (its `jyoti-toggle.sh` couldn't reach
  systemd and took the fallback that removes it): ekatva still held
  Nandādīpa, the bar said Akhaṇḍa. Now `jyoti-status.sh` reads ekatva's own
  saved level while it runs (bar-events watches that file too), and the
  toggle's fallback changes the marker only after systemctl succeeded.
  ekatva no longer drops Nandādīpa to Akhaṇḍa at 10% battery: the level
  is manual.
- **Jyoti is the same everywhere**: kendra's Jyoti tile reads ekatva's own saved level (`~/.local/state/ekatva/jyoti.json`), the source the bar and the phone already follow, instead of swayidle plus the marker file (which could be missing or stale), and, with kendra's file watching, it changes while open when the level is set from the phone or the bar.
- **The login screen can be used from the phone** (ekatva-link): with
  ekatva's `ekatva-greeter` installed, `greeter/apply.sh` writes greetd's
  command as `ekatva-greeter -- tuigreet-launch` (the same tuigreet, wrapped),
  so a re-run doesn't undo ekatva's install. A paired phone can then log in
  after a reboot; the screen says "Logging in from <phone>…".
- **A click on CPU or RAM toggles btop** (`btop-toggle.sh`): a second click
  closes it instead of opening another window on top. It quits rather than
  hides, since a hidden btop would still read every process every 2 s.

## 2026-11-28 (volume, brightness and the bell feel instant)

- **A volume or brightness key is one call into Vyom** (Vyom 0.11,
  `dev.vayu.Vyom.Osd.Step`): `volume_osd.sh` and `brightness_osd.sh` ask
  Vyom first, which already follows both levels, shows the slider at once
  and applies the step behind it (one `pactl`, or logind for the
  backlight). The slider looks the same. A press was ~11 processes and
  40-80 ms to the slider; now the script's shell and one `busctl`, 14-17 ms
  (brightness 10-16). The old way stays as the fallback (Vyom not running
  or older, no sound server).
- **The bell, Jyoti, phone link and Docker capsules follow at once**:
  bar-events refreshed a capsule 0.3 s after every event (to fold bursts);
  now the first event after a quiet spell refreshes at once and only the
  rest of a burst waits for one more refresh. Dismissing a notification to
  the bell's new count: 325-336 ms -> 25-30 ms (headless, waybar's exec).

## 2026-11-28 (one sound watcher on the desktop, not two)

- **The sound capsule follows Vyom's live state** (vyom/live.py, which
  follows the sound server for kendra anyway): bar-events listens to
  `dev.vayu.Vyom.State`'s `PropertiesChanged` for `volume` (only Vyom's
  state signals are routed to it) and builds the line with `bar-volume`'s
  new `from_state()`, so it no longer runs its own `pactl subscribe` (about
  1 MB) and a volume step costs one `pactl` run on the desktop instead of
  three (Vyom's `wpctl`, bar-events' two `pactl`s). Not slower: in a
  headless test (fake `pactl` at its real ~9 ms, waybar on signal 17) a
  step reached the capsule in 21-22 ms median through Vyom against 22 ms
  before; a 10-step scroll ends on the right value. Needs a Vyom that
  publishes the output's kind (bus, port, form factor) and publishes sound
  at once (vyom `dedup` branch, next release); with an older Vyom, without
  Vyom, or while it's restarting, bar-events follows `pactl subscribe`
  itself as before, and switches back when Vyom's state returns.
- The hotspot capsule keeps its own watchers: NetworkManager's
  `ActiveConnections` signal is a match rule, not a process, and narrower
  than Vyom's Wi-Fi state (which changes with every NetworkManager update),
  and `iw event` (who joins the hotspot) is something Vyom doesn't follow.

## 2026-11-27 (panels open instantly)

- **Vyom keeps the panels you open most ready** (`keep = ["dvara", "ganit",
  "smriti", "bhava", "kendra"]`, vyom 0.9.0): they never let go of their
  surface, so reopening is as fast as it gets; a panel you rarely open lets
  go after 10 minutes hidden.
- **kendra's tiles read Vyom's live state** (`live = …`, kendra 1.1.0):
  notifications and do-not-disturb from akashvani in the same process,
  jyoti from swayidle.service and its level file, the phone link from
  ekatva.service, the theme from GSettings, so opening kendra runs none of
  their status scripts. With Vyom's live state (NetworkManager, BlueZ,
  UPower, power profiles, audio, backlight), kendra opened in ~0.6-0.85 s
  and now in ~0.1 s (reopen ~30 ms), urja in ~0.86 s and now ~70 ms.

## 2026-11-27 (an idle desktop wakes less)

Measured at idle on this laptop (2 cores), per-thread context switches
from /proc and each unit's cgroup CPU:

- **Neovim stops its plugins' polling while it doesn't have focus**
  (`nvim/.config/nvim/lua/quiet.lua`): lualine drains its refresh queue
  every 16 ms and redraws every second, noice checks for updates every
  33 ms, which-key the mode and snacks' statuscolumn its cache every 50 ms,
  lazy.nvim its config every 2 s, focused or not. 2 s after FocusLost
  (tmux's focus-events) those timers stop; FocusGained or the first key
  starts the same ones again. An unfocused Neovim: ~117 wakeups and ~5 ms
  CPU a second before, 0 after (each of the two that sat in detached tmux
  sessions). A pane you can see but aren't in keeps its last statusline
  until you go back (Troubleshooting).
- **dev-ports reads /proc instead of running `ss`**, and does nothing more
  when the listening sockets (and the tmux server) are the ones it saw
  last time: no process mapping, no tmux calls (one `tmux` call, not four or
  five, when they changed). Its run every 15 s went from ~70 ms of CPU plus
  4-5 processes to ~35 ms and none; loaded as a module (`Watch().poll()`,
  for bar-events) a look costs ~2 ms and no process at all.
- **gh-review-count asks GitHub only when something happened**: the
  accounts come from gh's `hosts.yml` (not `gh auth status`, which checks
  every token online); the two searches run when the account's
  notifications changed (a conditional request with the last ETag,
  answered 304 for free, at most as often as GitHub's X-Poll-Interval) or
  every 10 minutes (your own new pull request makes no notification). A run
  with nothing new: 2 gh calls per account instead of up to 9.
- **battery-limit-watch forks nothing on its minute tick**: its readers use
  bash's `read` instead of `$(cat ...)` (~10 processes a minute before).
- **The bar polls less**: the hotspot capsule only on bar-events' signal
  (NetworkManager, `iw event`; it also ran its script every 30 s), the
  battery's fallback every 60 s (was 10; plugging in still shows at once
  through battery-limit-watch), CPU and memory every 5 s (was 3).
- **bar-events runs dev-ports' code itself** instead of starting the script
  every 15 s: a look is two /proc reads (~1.5 ms, no process). It also drops
  the theme signal (11), which no capsule has listened to for a while.

## 2026-11-27 (two fewer Python processes behind the bars; capsules are a `cat`)

- **The sound capsule is no longer its own process, and is faster**:
  `bar-events` (already running for the other capsules) follows `pactl
  subscribe` in its main loop, builds the line with `bar-volume`'s own code
  (two `pactl` runs side by side, no debounce), writes it to
  `$XDG_RUNTIME_DIR/vayu/bar/volume.json` and signals waybar (signal 17),
  whose exec is now a `cat` of that file. A scroll step reached the capsule
  in ~80 ms with the old streaming `bar-volume` (it waited 50 ms for a burst
  to settle, then ran pactl twice); now ~26 ms (headless test, pactl at its
  real ~9 ms). One less interpreter (about 7 MB with its swap).
- **bell, jyoti, ekatva and docker are a `cat` too**: bar-events runs their
  scripts itself (off waybar), writes the line beside volume's and signals
  only when it changed; waybar's exec is `cat <file> || <script>`, so it
  still works without bar-events. Docker's script takes the count bar-events
  already has (`docker-status.sh N`): one `docker ps` per change instead of
  two. bar-events now also watches `~/.local/state/jyoti/enabled`, so the
  lamp's level shows even when nothing else signals it. When bar-events
  stops it removes the files (the scripts take over).
- **Watchers die with bar-events**: `pactl subscribe`, `iw event`, `docker
  events` and a fallback `vesha waybar` run under `setpriv --pdeathsig`
  (and `bar-volume`'s own stream sets PR_SET_PDEATHSIG), so a killed
  daemon leaves no orphan (a `pactl subscribe` had lived on for a day).
- **The tmux Claude capsule no longer keeps `vesha waybar` running**:
  `bar-events` asks `vesha waybar --sources` (vesha v0.7.0) which files the
  line comes from, watches them, and runs `vesha waybar --once` when one
  changes: a switch at once, a usage change at most once a minute (what the
  stream did). About 18 MB less. With an older vesha it follows the stream as
  before. Trade-off in docs/TROUBLESHOOTING.md ("tmux bar: the Claude usage
  capsule is a few minutes late after a reset").
- Measured: `bar-events` grows by about 1 MB; `bar-volume` (7 MB PSS+swap)
  and `vesha waybar` (18 MB PSS, fresh) go. `nada waybar` stays: its playing
  bars move twice a second, which a one-shot would have to be started for.
  `vesha watch` stays: it is vesha's own watcher (warnings, switching at the
  limit), not a bar feed.

## 2026-11-27 (agents' MCP through pranali; the bar stops asking narada)

- **pranali** joins the kosha packages (before narada, darshan and
  sutradhar, which run it): one tiny pipe from every AI agent's MCP client
  to the tool's daemon, whose socket systemd now holds
  (`<tool>-mcp.socket`), so a daemon restart no longer drops agents.
- **The mail capsule follows `counts.json`**: narada now writes its unread
  counts to `~/.local/state/narada/counts.json` only when one changes, and
  `bar-events` watches that file instead of narada's database folder, which
  changed about every second with WhatsApp syncing and made it run
  `narada status` every ~3.6 s, all day. An older narada without the file
  keeps the old watch.

## 2026-11-26 (less memory and fewer wakeups)

- **An idle Gradle daemon exits after 15 minutes** (`gradle` package,
  `~/.gradle/gradle.properties`; Gradle's default is 3 hours). A project
  asking for an 8 GB heap left one sitting on ~9 GB of RAM and swap after a
  build; swap use went from 14.7 to 6.4 GB when it stopped.
- **ekatva and sutradhar run Node with a 1 MB young generation**
  (`NODE_OPTIONS=--max-semi-space-size=1` in their `node.conf` drop-ins):
  about 9 MB less each for these always-on daemons.
- **The sound icon only wakes for the output itself**: `bar-volume` matched
  any line with "sink" in it, so every app's sound stream (`sink-input`)
  cost two `pactl` runs; it now watches `on sink #`, `on card #` and
  `on server` only.

## 2026-11-26 (the sound icon follows the output)

- **The bar's sound icon shows what you're listening on**: earbuds,
  headphones, a Bluetooth speaker, the car, a TV, or the laptop's own
  speakers (by level, as before). Bluetooth ones are blue, red when muted;
  the tooltip names the device. `bar-volume` (a waybar custom module)
  listens to the sound server, so it changes the moment the buds connect;
  it replaces the built-in `pulseaudio` module, which can't tell earbuds
  from headphones. Earbuds are Bluetooth headsets whose name says buds,
  pods or earbuds. Clicks, scroll and alignment are unchanged.
- Brightness on the bar only scrolls now (no click); Docker's whale and
  count are centred in their capsule.

## 2026-11-26 (Bluetooth and Wi-Fi without reboots)

- **Wi-Fi power saving is off** (`wifi-powersave-off.conf`): iwlwifi dozed
  between beacons, missed them and dropped the link, sometimes until a reboot.
- **The Bluetooth chip no longer autosuspends** (`btusb-no-autosuspend.conf`):
  Intel's chip sometimes didn't wake from it.
- **After every resume, `vayu-radios` checks both**: Bluetooth that doesn't
  answer gets btusb reloaded and bluetoothd restarted; Wi-Fi stuck
  "unavailable" gets its radio toggled. `system/apply.sh` applies all three
  live without dropping the connection. setu and tarang also retry a failed
  connect and offer Reset when a chip stops answering.

## 2026-11-26 (colour on the bar)

- **The bar has colour where it says something**: the Docker whale in its
  blue; the CPU and RAM chips green, yellow from 60%, red from 85%; the
  battery red when low and kesari (peach) while it charges; Jyoti's lamp sky
  blue for Akhaṇḍa and kesari for Nandādīpa, its outline to match. Wi-Fi,
  Bluetooth and the phone stay white.

## 2026-11-25 (the website is Spatial)

- **vayu.theyashsawarkar.dev, redesigned**: graphite glass over the desktop's
  own picture, a floating nav where the page you're on is the white pill, the
  logo in white. The homepage starts with a tour of the real desktop,
  switched by pills named after the keys that open each panel (quick
  settings, apps, Wi-Fi, every key, notifications). Below it come every tool
  made for Vayu with its logo and site, the install line with Stable and
  Nightly, and the docs. The doc pages' "On this page" list is a glass panel
  that shows where you are as a brighter pill.
- New screenshots (`assets/shots/`), all from a private desktop with made-up
  data: a made-up user, Wi-Fi networks, mail and notifications. The README
  shows them too. The old Catppuccin-era pictures are gone; only the boot
  splash shot stays.

## 2026-11-25 (secrets go through dvarapala, never the chat)

- **Agents ask for a secret through dvarapala** (1.8.0: `"secrets"` in a
  request): you type it into its window and it's saved to a file only you
  can read; the agent never sees it. The global agent notes
  (`claude/.claude/CLAUDE.md`) say so, and AI-TOOLS.md mentions it.

## 2026-11-25 (Spatial: Vayu's new look)

- **The whole desktop is Spatial now**: graphite glass that floats, very
  round, near-white for where you are, colour only where it means
  something, no glows. Chosen from nine directions drawn on the same desktop
  (liquid glass, spatial, aurora, Material You, clay, soft UI, minimal,
  poster). The Vayu theme in varna is Spatial (the old look is `varna apply
  catppuccin-mocha`); Vyom, every Vyom tool, drishya, vinyasa, dvarapala,
  pramana, sutradhar, vaikhari and every tool's website follow it.
- **sway**: thin 1 px rims, 8 px gaps, 20 px corners on windows and 28 on
  floating ones and Vyom's panels, deeper blur (3 passes, radius 8,
  saturation 1.3) and bigger soft shadows. The red focused-window border
  is gone: the theme sets borders (a thin light rim when focused). The bar's
  capsules are blurred glass too (`layer_effects "waybar"`).
- **waybar**: graphite glass capsules with a lit top edge instead of a
  glow in each capsule's own colour; the current workspace is a near-white
  pill. Every icon is white, as in the design (Jyoti too: a white line
  diya, its flame filled for Nandādīpa); only an alarm is coloured (red for
  disconnected, muted, and CPU or RAM from 85%; no yellow step). The text is
  in the interface font with fixed-width digits. Clicking CPU or RAM opens btop
  in the theme's colours (it ran without varna's config before).
- **The website** (this repo's) has the same look.
- The rule is written down: `docs/ARCHITECTURE.md` "One look", CLAUDE.md,
  AGENTS.md and the `tool-identity` skill.

## 2026-11-25 (a clean Android emulator window)

- **`phone-emu`**: starts the Android emulator without its own window (a user
  unit, log in the journal) and shows the phone with scrcpy, one floating
  window in the phone's shape. Closing it leaves the phone running;
  `phone-emu stop` ends it, `phone-emu start` runs it with no window at all.
- **The emulator's own window floats too**: tiled, it left most of its tile
  white. Its toolbar (a separate window) goes beside the phone.

## 2026-11-24 (no more memory freezes)

- **earlyoom replaces systemd-oomd**: the laptop froze solid when RAM ran out
  (four Claude sessions, a browser, vitest's workers and mongod). systemd-oomd
  was running but watching nothing, and set up it would close the whole
  desktop. earlyoom closes only the biggest offender, preferring dev jobs and
  never the desktop, and a notification (`earlyoom-notify.service`) says what
  it closed. systemd-oomd is masked.
- **Swap is 8 GiB zram + 8 GiB on disk, always**: zram no longer depends on
  RAM size, and `vayu-swapfile.service` puts back `/swap/swapfile` (its own
  btrfs subvolume, outside snapshots) at every boot if it's missing or the
  wrong size. `vayu-verify` checks both. Nothing to do on a new machine: on a
  disk short of room it makes the biggest swapfile that keeps 10 GiB free and
  grows it to 8 GiB at a later boot; it never shrinks one, and a filesystem
  that can't hold a swapfile (btrfs over several disks) just gets zram.
- **CPU and container load are set, not left to defaults**: the scheduler's
  autogroup (a build maxing every core in one terminal gets one share, so the
  desktop stays responsive) is in `99-custom.conf`; Docker's slice reclaims
  container memory above 60% of RAM before the desktop is squeezed.
- **CPU and RAM on the bar**: two small capsules, a chip (CPU) and a RAM
  stick, whose colour is the status: green, yellow from 70%, red from 90%,
  outline included. No numbers on the bar; the tooltip has them (and GiB
  used, swap), a click opens btop in a floating window.
- **The volume, brightness and battery capsule is compact**: 186 px instead
  of 234, the parts closer together, contents centred. Muted volume shows the
  red muted icon and 0% (the word "Muted" needed the extra room).
  The network capsule is just the Wi-Fi icon now: the speed is in its click
  panel.
- **The right side of the bar lines up**: every icon-only capsule is the same
  36 x 33 px with its icon centred (measured: within half a pixel), 8 px
  apart. The bar's font is now JetBrainsMono Nerd Font *Propo*, whose icons
  are as wide as they draw; the monospaced one pushed icons 2-4 px right.
  CPU's icon is the octicon chip, picked from a page of options.
- **Jyoti on the bar: click puts it out, right-click switches the level**
  (Akhaṇḍa <-> Nandādīpa). The capsule only shows while the flame is lit, so
  a click used to "toggle" it off anyway; now it's explicit. Nandādīpa needs
  ekatva (it holds the lid block); without it, right-click says so.
  `jyoti-toggle.sh off|switch|akhanda|nandadipa` do the same from a script.
- **Quick settings picks Jyoti's level**: while Jyoti is lit, a row under the
  tiles has Akhaṇḍa and Nandādīpa buttons (kendra's new tile `levels`), and
  the tile's subtitle names the level instead of always saying Akhaṇḍa.
- **The volume and brightness pop-up is redone** (akashvani): a coloured
  icon and bar (volume blue, brightness yellow, as on the bar), "65%", and
  one pop-up that replaces itself. The OSD scripts send standard icon names;
  the old file paths showed a generic "N" on a plain white line.
- **No tooltip on volume and brightness**: it popped up over the slider
  pop-up (top right) while you scrolled. Their values are on the capsule and
  in the pop-up.
- **Tooltips have one look**: a bold title in the capsule's colour with its
  value, the details, then a small dim line of what a click does;
  in the UI font on a rounded dark card. The battery says what it's doing
  (time left and power draw, time to full, full on the charger).

## 2026-11-23 (sutradhar: agents in your browser)

- **vaikhari is retired**: sutradhar posts to X and LinkedIn from your own
  browser (the `post-about-tool` skill), so the prefix B popup, its plugin,
  its scheduler service and its MCP server are gone. Its data stays in
  `~/.local/share/vaikhari` and `~/.config/vaikhari` until you delete them.

- **sutradhar** replaces Claude in Chrome for every agent: one extension for
  Chrome, Firefox and Zen and a daemon (`sutradhar.service`, in the session's
  units), installed by kosha and given to every agent by vishvakarma.
  Payments, passwords and OTPs are always handed to you, with a notification.
- **Super+Shift+Delete stops every browser agent** (`sutradhar stop`).
  Not Super+Shift+Escape: Vayu's keymap turns Shift+Esc into `~`.

## 2026-11-23 (Jyoti's flame)

- **The bar's Jyoti icon is a flame now**: blue for Akhaṇḍa, bright red for
  Nandādīpa (in place of the diya and the samai). A vector drawn at exactly
  the 18 px the bar shows it at (36 px for 2×), so it's sharp. The same
  flame as ekatva's phone app, Darpaṇa and kendra; the source is ekatva's
  `jyoti-art.ts`.

## 2026-11-18 (no secret leaves this machine through git)

- **Every commit and push is checked for secrets**, in every repo:
  `core.hooksPath` points at the new `git` package's hooks, which run
  `secret-scan` (gitleaks; files that are secrets by their kind, like `.env`,
  keys and keystores; and your own private strings, such as phone numbers, kept
  only in `~/.config/git/private-patterns`) and then the repo's own hooks. It
  never prints a secret, only where it is. Why: a phone number reached
  ekatva's public history in a test; the history was rewritten.
- On GitHub, secret scanning and push protection are on for every public
  repo, so a known kind of secret is refused there too.
- `install.sh` installs `gitleaks` and `git-filter-repo` and sets the hooks up;
  the rule is in CLAUDE.md / AGENTS.md ("Secrets") and the global agent
  notes. A refused commit: TROUBLESHOOTING.md, "Git: a commit or push is
  refused".

## v1.27.0-nightly -- 2026-11-17

## 2026-11-17 (nightly: your phone on the laptop, Jyoti, notifications of our own)

- **akashvani 0.6.0**: phone calls from ekatva as call cards (Answer left, Reject
  right, a camera for video calls), one standard card size with long text cut
  with "…", no timer bar; only an incoming call stays up, everything else hides
  after a few seconds; one card per missed call, with Call back and Dismiss.
- **Darpaṇa 0.1.0** (new): ekatva's window in Vyom, `Super+o`. Home, messages
  and calls with search, a new Files page with its own send picker.
- **ekatva 0.1.0** (first release): calls reach the laptop with the phone away
  (WhatsApp voice and video too), the call on the bar, lock and sleep from the
  phone fixed, caffeine is **Jyoti** (Śānta, Akhaṇḍa, Nandādīpa).
- **Vyom 0.8.0**: a hand pointer over what's clickable, one ring in text boxes.
- **kendra 0.4.0**: the caffeine tile is Jyoti, with its lamp.
- **varna 0.1.13**: akashvani's cards follow the theme. **kosha 0.5.3**: darpana
  in the registry.
- After updating: `kosha update`, `kosha install darpana`, then
  `systemctl --user restart vyom`; on the phone, ekatva's latest build.

## v1.26.0-nightly -- 2026-11-09

## 2026-11-17 (akashvani replaces mako: our own notification server)

- **Notifications are Vayu's own now**: akashvani (the Vyom tool behind
  `Super+Shift+n`) is the notification server itself, inside the Vyom daemon
  (no extra process), and mako is gone. The popups are glass cards in the
  theme's colours with the app's icon or the notification's picture, action
  buttons right on the card, a bar for volume and brightness that moves in
  place, a red frame for urgent ones, a slide in and out, hover to keep one,
  and "+N more" past three. They hide while the notifications panel is open.
- mako's settings moved to `[plugin.akashvani]` in `vyom/config.toml`
  (top right, 420 px, 3 s / 2 s low / 6 s urgent and actionable, the message
  sound, batsignal's warning staying till you plug in); every popup setting,
  rule and CSS class is in akashvani's README.
- Modes are akashvani's: `notification-mode.sh` sets them with `akashvani
  mode`, and akashvani remembers them across restarts, so
  `notification-mode-restore.sh` is gone. Switching into do not disturb still
  shows its own notice (a `show_in_dnd` rule); urgent ones still show in dnd.
- The bar's bell asks akashvani over D-Bus (busctl, no Python), and
  bar-events.py also refreshes it when the mode changes from the panel or a
  timer (akashvani's `Changed` signal), not only from `Super+n`.
- Scripts use the `akashvani` command (makoctl's commands and JSON):
  battery-warning-dismiss.sh, notification-actions.sh (`akashvani menu`),
  update-apply.sh (`akashvani reload`).
- `sway-session.sh` no longer starts mako; install.sh links akashvani's D-Bus
  activation file, so a notification sent before Vyom starts starts Vyom,
  not mako. mako's stow package, its unit drop-in and its pacman entry are
  gone; sway's blur for the popups matches their 20 px corners.
- Trade-off: notifications now live in the Vyom daemon; if it restarts, a
  notification sent in those seconds waits for it (D-Bus starts it).
  TROUBLESHOOTING.md, "Notifications: none show".

## 2026-11-17 (Darpaṇa: ekatva's window has its own name)

- **ekatva's laptop popup is Darpaṇa** (दर्पण, the mirror), its own Vayu tool
  (it was ekatva-vyom): Super+o opens `vyom darpana`; it's in the install
  manifest (kosha's registry) like every Vyom tool.

## 2026-11-17 (the phone's call on the bar)

- **A call in progress shows on the bar**, left of the bell: who, and for how
  long ("Suhani Rawat · 1h 20m"), green while you're on it, yellow and
  breathing while it rings. Click opens ekatva on Calls; right click hangs
  up. It's `custom/call`, one long-running `ekatva call --waybar` (no
  polling); hidden with no call. A video call shows a video camera facing
  right (`video-call-symbolic.svg`, recoloured to the capsule's colour), the
  same drawing as the notification's.

## 2026-11-17 (caffeine is now Jyoti)

- **Caffeine is renamed Jyoti** (ज्योति, the flame), across Vayu, with named
  levels: **Śānta** (शान्त, at rest: as usual), **Akhaṇḍa** (अखण्ड, the unbroken flame: no dimming, lock or sleep)
  and **Nandādīpa** (नन्दादीप, the lamp kept burning day and night: also with
  the lid closed). `jyoti-toggle.sh` / `jyoti-status.sh` (were caffeine-…),
  the bar capsule `custom/jyoti`, kendra's `jyoti` tile, bar-events,
  Super+Shift+a, and the state file `~/.local/state/jyoti/enabled` (moved
  over).
- **The capsule shows its level's lamp**, a plain line drawing instead of the
  coffee-cup glyph: the diya in blue for Akhaṇḍa, the samai in ember for
  Nandādīpa (`waybar/jyoti-*.svg`, CSS pictures drawn at exactly their 18 px,
  with @2 versions for a scaled screen: sharp, the same drawings as ekatva's
  phone app and popup). At Śānta the capsule is hidden.
- **Fixed: turning it off with Super+Shift+a (or the bar, or quick settings)
  left the laptop unable to sleep** when the phone had turned it on: the
  toggle only restarted swayidle, and ekatva's sleep block stayed. With ekatva
  running, the toggle now goes through `ekatva jyoti`, so off is off.

## 2026-11-17 (ekatva opens as a Vyom popup)

- **Super+o opens ekatva as a Vyom popup, at once**, instead of starting its
  Electron window. `ekatva-open.sh` calls `vyom ekatva` (Super+Ctrl+o:
  `vyom ekatva pair`); the floating-window rule for the old window is gone.
  The popup is its own repo (ekatva-vyom), linked into Vyom's plugins.
- **The Electron window is gone** (removed from ekatva): the keybinding search
  no longer lists its 39 keys; the popup's keys show under Vyom.

## 2026-11-16 (the Claude usage capsule survives a reboot)

- **The Claude usage capsule (`work 72%`) no longer disappears after a reboot.**
  bar-events.py started before tmux, so its one write of `@claude_limit` failed,
  and `vesha waybar` only prints when something changes, so the capsule stayed
  empty until the account or its usage moved. tmux.conf now runs
  `bar-events.py --tmux-claude` on load (as it does for Docker and narada),
  which asks `vesha waybar --once` (vesha v0.6.0).
- **vesha v0.6.0**: when every Claude account is at its limit, the watcher
  switches to the one whose limit resets first instead of staying put (vesha's
  CHANGELOG and ADR 12 have the details).

## 2026-11-16 (ekatva's window floats)

- **The ekatva window (Super+o) floats**, centred at 1040×720 with Vayu's blur,
  rounded corners and shadow, instead of tiling the whole workspace
  (`for_window [app_id="^ekatva$"]` in sway/config; the window now sets that
  app id). It also opens at once: closing it only hides it, and Super+o wakes the
  hidden window instead of starting Electron again (it quits after 30 minutes
  hidden, to free its memory).

## 2026-11-15 (caffeine's Strong level on the bar)

- **The caffeine capsule shows which level it's on**, in the same colours as
  ekatva's phone app and window: **On** is blue (cup), **Strong** (ekatva's level
  that keeps the laptop running with the lid closed) is ember with a brighter
  glow (the same cup: the colour says the level). ekatva writes the level into `~/.local/state/caffeine/enabled`;
  `caffeine-status.sh` reports class `strong` for it (`caffeine-toggle.sh` still
  leaves the file empty, which reads as On). Quick settings' caffeine tile counts
  both as on (`on_when` matches `active|strong`). The colours are
  `@caf-on` / `@caf-strong` in waybar's style.css, fixed rather than from varna,
  so the bar matches the phone in every theme. Waybar picks up the new style on
  its next start.

## 2026-11-14 (ekatva switch; boot, disk, browser and Docker tuning)

- **ekatva has an on/off switch, off by default and remembered across reboots**
  (like caffeine): quick settings' "Phone link" tile (`Super+q`) or
  `ekatva-toggle.sh on|off|toggle`. Off stops `ekatva.service` (no daemon, no port).
  `sway-session.sh` starts it at login only when it was left on
  (`~/.local/state/ekatva-switch/enabled`). While it's on the bar shows a green
  capsule (`custom/ekatva`, signal 13, followed by bar-events): click opens ekatva,
  right click turns it off. `Super+o` / `Super+Ctrl+o` say "ekatva is off" instead
  of failing silently (`ekatva-open.sh`), and never turn it on by themselves.
- **Boot menu: no 3 s wait.** `system/apply.sh` sets systemd-boot's `timeout 0`;
  hold Space while the machine starts for the menu.
- **btrfs mounts are `noatime`** (were `relatime`, which still wrote every read
  file's access time once a day: a copy-on-write metadata write per file on the
  first boot of the day). `system/apply.sh` edits `/etc/fstab` and remounts.
- **BFQ disk scheduler for SATA SSDs and hard disks** (`60-ioschedulers.rules`;
  NVMe stays `none`): a big write (docker pull, a build, an update) can't make
  the app you're opening wait behind it.
- `vm.vfs_cache_pressure = 50`: directory and inode caches are kept longer, so
  launching the same apps doesn't walk the disk again.
- **Video is decoded by the GPU in Zen and Firefox, and YouTube no longer sends
  AV1 to a GPU that can't decode it** (`browser-perf-prefs`: a marked block in every
  profile's `user.js`, found through `profiles.ini`; run by `install.sh` and at
  login). This laptop's Kaby Lake GPU decodes VP9 and H.264, not AV1, so every
  YouTube video was decoded by the CPU. Tabs are saved every 60 s, not 15 s.
  Restart the browser once to apply.
- **Docker containers run in `containers.slice`** (CPU and I/O weight 30 against
  the desktop's 100; `system/etc/docker/daemon.json` `cgroup-parent`): a dev stack
  yields to what you're using and gets the whole machine when you aren't. From
  Docker's next start.
- mudra 0.6.1: the keybinding search no longer reads every config when Vyom starts
  (1.6 s of CPU in the login rush); it loads the last read from disk and reads
  again a minute later.

## 2026-11-14 (Faster after a boot; KDE Connect removed)

- **KDE Connect is gone; ekatva is the phone link.** Removed: `kdeconnect.service`,
  `phone-events.service` and `phone-events.py` (ring, received files, pairing
  prompts), the waybar phone capsule (`phone-status.sh`, bar-events' KDE Connect
  signals), the `kdeconnect/` stow package, its hidden `.desktop` overrides, its mako
  rule and sway window rules, the `kdeconnect` package and its firewall ports
  (`UFW_ALLOW` is empty), and the Vyom phone panel **doot** (`Super+Shift+o`, it only
  spoke KDE Connect; not in `KOSHA_PACKAGES` any more). `xdg-desktop-portal-luminous`
  went with it: it served only KDE Connect's remote input (RemoteDesktop), and was the
  slowest portal at login. `Super+Ctrl+a` only picks a notification action now
  (stopping a KDE Connect ring was the other half). The phone: `Super+o` (ekatva).
- **The first Super+d after a boot is instant** (Vyom 0.7.4, dvara 0.3.1): Vyom
  draws the launcher once off screen when it starts, so the first opening doesn't pay
  GTK's one-time work (0.6 s on an idle machine, seconds during the login burst; now
  ~20 ms, like every later one), and dvara loads its app list and icons then.
- **Apps opened from the launcher run in their own scope**, not inside `vyom.service`:
  Zen was in Vyom's cgroup (1.2 GB "Vyom"), and stopping or restarting Vyom would have
  closed the browser.
- **Background daemons yield to what you use:** narada, vaikhari, vesha, vishvakarma,
  ekatva, update-check, tmux-autosave and the wallpaper fetcher run in systemd's
  `background.slice` (CPU weight 30 against 100), through drop-ins
  (`<unit>.service.d/background.conf`, in `STOW_REAL_DIRS`) or their own unit. On a
  2-core laptop the burst of ~20 services at login is what made the first launcher and
  browser slow; now panels, the bar and apps go first. Idle, nothing changes.
- **bar-events used 8.7% of a core at idle**: while WhatsApp syncs, narada's database
  changes about every second, and the 1 s debounce ran `narada status` and three
  `tmux set` every 1.4 s. It is throttled to one check every 3 s (the last change is
  always seen), and only sets the tmux options that changed: 1.5% now.
- **The REC capsule isn't polled:** waybar ran `wf-recorder-status.sh` every second,
  all day. It runs on signal 16 now, which `wf-recorder-toggle.sh` sends every second
  only while it records.

## 2026-11-13 (nāda and drishya: a close key, and :q closes)

- `Super+Ctrl+m` closes nāda and `Super+Ctrl+y` closes drishya: they quit the
  player, as `:q` inside it now does (`:hide` hides). `Super+Shift+m` and
  `Super+y` / `Super+Shift+y` stay toggles; a toggle on a window that's open on
  another workspace brings it here, focused, instead of doing nothing visible.
  Both players also quit cleanly on `systemctl --user stop` and at logout.

## 2026-11-12 (Browsers' tabs, menus and toolbars are a normal size again)

- Chrome and Zen drew their tabs, address bar and menus far too big next to the
  pages: GTK's interface font in dconf (`font-name`) was `Adwaita Sans 24`, set by
  something outside the repo, and both browsers take their own UI font from it.
  It is `Adwaita Sans 11` (GNOME's default) again, and is now pinned in
  `DCONF_SETTINGS` (written by `install.sh`) and in `gtk-3.0` / `gtk-4.0`
  `settings.ini`, so it can't drift silently. See Troubleshooting, "Fonts:".

## 2026-11-10 (Super+Shift+y opens the video player too)

- `Super+Shift+y` toggles drishya, as `Super+y` does.

## 2026-11-09 (MPD's socket exists now)

- nāda said "MPD isn't running" and rmpc couldn't connect while MPD was running:
  nothing created `$XDG_RUNTIME_DIR/mpd`, so MPD couldn't bind the socket that
  `MPD_HOST` points at, and since `localhost` bound fine it carried on without saying
  so. The `mpd.service` drop-in now has `RuntimeDirectory=mpd`. MPD was already enabled
  at login; `mpd.socket` stays off, as it would listen on every interface.

## 2026-11-09 (Vyom panels: a compact kendra, tarang's live dashboard, buds battery per part)

- **Vyom 0.7.1 / 0.7.2**: the footer's key hints never widen a card any more (kendra was
  about 700 px for 420 asked); its gaps are 12 px. In a grid (bhava's emoji),
  `Ctrl+H` / `Ctrl+L` move left / right like `Ctrl+J` / `Ctrl+K`, instead of switching
  the category; tabs stay on `H` / `L` and `Tab`.
- **kendra 0.3.1** (quick settings, `Super+q`): more compact (about 450 px wide, smaller
  tiles, icons and sliders); a click on a tile's `>` arrow opens its panel (Wi-Fi in
  tarang, Bluetooth in setu, the hotspot), a click elsewhere on the tile toggles it.
- **tarang 0.5.0** (Wi-Fi, `Super+Shift+w`): the right side is a live dashboard:
  download and upload every second with peak and average, the last minute as a graph,
  totals, connected time, signal with its history, and the connection at a glance
  (internet state, security, band, IP, router, link rate, DNS, access point, IPv6). It
  reads the card's own counters: no speed test, no ping, only while open. The network
  you're on is listed again (the list looked empty with nothing else in range).
- **setu 0.4.0** (Bluetooth, `Super+Shift+b`): left bud, right bud and case battery for
  Google Fast Pair buds (tested on OnePlus Nord Buds 3 Pro), read from their broadcasts
  while the panel is open; nothing is sent to the buds. Without Fast Pair, the single
  level as before.
- **bhava 0.4.1**: the footer says `Ctrl+H/J/K/L move`.
- After updating: `kosha update`, then `systemctl --user restart vyom` (not `vyom reload`).

## v1.25.1-nightly -- 2026-11-09

## 2026-11-09 (keybinding search: "filter" is a verb)

- `keybind-search.py --check --strict` failed after `kosha update` on sangam v2.5.0's
  `Space f f` "Filter the list (as /)": `filter` wasn't in `VERBS`, although the grammar's
  `Space f` group is "find / filter" and already accepts it. Added; the strict check is OK
  on the whole live system (every tool updated, Vyom restarted, tmux reloaded).

## v1.25.0-nightly -- 2026-11-09

## 2026-11-09 (narada and vishvakarma join the Space grammar)

- **narada v0.12.0** ([github.com/Theyashsawarkar/narada](https://github.com/Theyashsawarkar/narada)):
  the two tools left out of v1.24.0 now follow the shared Space grammar too.
  - Keys are data on vyākaraṇa (now **v0.2.0**: Backspace goes up a level of a pending
    `Space` sequence). Counts, `H`/`L` places, Space groups with a nested which-key,
    `Space Space` palette, `dd` with a `y`-only confirm that refuses when its target moved.
  - A floating `:` command bar (completion, history, `:news` for what moved), Vim verbs
    (`d{motion}`, `.`, `u`/`Ctrl+r`, marks, the jump list) and Vim inside the message box.
  - **WhatsApp statuses stay quiet**: viewing, playing or marking one sends no "seen"
    receipt and no presence (online, typing, watching) to their poster.
  - The unreleased work from other sessions ships with it: chat bubbles in WhatsApp's
    layout, online status, Claude drafting your reply (`A` / `Space k d`), `Ctrl+g`
    polish, a sent message shown once, and a try-it page on the website.
  - The hidden old keys are gone: only keys on the key sheet act (plain `e` archives on
    purpose and `u` undoes it).
- **vishvakarma v0.5.0** (and the dsr work as **v0.4.2**): vim keys in `vishvakarma ui`
  with Space as the leader; `x` (on/off for every agent) now asks first.
- After updating: `kosha update`, then reopen narada's popup (`prefix e`).

## v1.24.0-nightly -- 2026-11-09

## 2026-11-09 (Space leader in every tool: the tools' releases)

- **Every Vayu tool is vim-driven, with the same Space letters** (the grammar in
  `docs/KEYBINDINGS.md`, "The Space grammar"): NORMAL and INSERT modes, `Space` as the
  leader with a which-key strip, `?` for every key, `Space Space` for a palette of every
  action, and one confirm where only `y` says yes. `Space t` tabs, `u` toggles, `y` copy,
  `f` find, `s` sort, `r` refresh, `a` add, `d` delete, `e` edit, `o` open outside,
  `g` go to, `m` mark, `,` settings and `k` the AI mean the same in every tool.
- Released together: Vyom 0.7.0 (the modal engine, `keys.py` 1.0.2) and its tools ganit
  0.5.0, bhava 0.4.0, dvara 0.3.0, smriti 0.4.0, mudra 0.6.0, raga 0.3.0, akashvani 0.4.0,
  patra 0.3.0, doot 0.3.0, setu 0.3.0, tarang 0.4.0, urja 0.3.0, vishram 0.3.0,
  kendra 0.3.0; the new Go module vyakarana 0.1.0 under darshan 0.2.0, pattan 0.2.0,
  nauka 0.2.0, vaikhari 0.5.0; sangam 2.5.0, vesha 0.4.0, nada 0.3.0, drishya 0.3.0,
  vinyasa 0.2.0, dvarapala 1.7.0, pramana 0.3.0, and ekatva's desktop app.
- **Safety:** the power menu no longer locks on `Space` or `l` and no longer reboots on
  `r` (reboot is `b`; any key cancels a countdown); quick settings locks on `Space l`;
  ekatva no longer rings the phone on a bare `r`; Ctrl+Backspace in a search box deletes
  a word instead of dismissing every notification; sangam's PR actions work again.
- Not yet: narada (its own redesign uses the same letters) and vishvakarma.
- After `kosha update`: restart Vyom with `systemctl --user restart vyom` (not
  `vyom reload`: a reload would load the new tools into the old core); reload tmux with
  `prefix r`; dvarapala and pramana take effect after their `install.sh` (root).

## 2026-11-08 (The Space grammar: a tmux launcher, vim modes in the pickers)

- **`Ctrl+a Space` opens a launcher**: every tool by group, which-key style. `n m` mail,
  `n c` chat, `x d` Docker, `v p` pull requests, `c a` Claude accounts, `t 3` window 3…
  Type the letters straight through, or wait a quarter second for the menu. The old
  direct keys (`Ctrl+a G`, `e`, `P`, `D`, `B`, `C`, `A`, `v`) all stay. tmux's own
  `Ctrl+a Space` (next layout) is gone: layouts stay on `Ctrl+a Alt+1..7`.
- **The tmux pickers have Normal and Insert modes** (`fzf-vim.sh`): they start typing as
  before; `Esc` goes to Normal (`j`/`k`, `gg`/`G`, `Ctrl+d`/`u`, `q`), `Esc` again closes,
  and `i`, `a` or `/` type again. In the session picker `dd` kills a session, and both
  `dd` and `Ctrl+x` now ask first (`y` kills, any other key keeps it); before, `Ctrl+x`
  killed at once.
- **The keybinding search knows the grammar** (keybind-search.py): a key's vim mode
  (`# keybind: <Source>/<scope>:normal | ...`), leader groups (`# keybind-group:`),
  `--list --keys "space y"`, `--groups`, every tmux key table (the floating-pane `move`
  table and the launcher), and `--check` warnings for keys that break the grammar
  (failures with `--strict`). It no longer reads kosha's `*.kosha-release` copy of a
  tmux plugin, which showed narada's old sandesh-era keys beside the new ones.
- mudra (`Super+Shift+/`) shows the modes and leader keys (mudra, unreleased).
- Fixed before release: in a picker's Normal mode, `:`, `;`, `=`, `$`, `[`, `<`, `|` and the
  other punctuation keys still typed into the search (only letters, digits and `/ ? - . _`
  were caught); now every printable key but `,` `(` `)` `'` is. `--check --strict` failed
  on darshan's `N G` (a count, then `G`) as if `N` were the key beside darshan's own `N`;
  a count placeholder is no longer read as a key. `--groups` listed two bogus groups from
  vesha's and vinyasa's key-table generators (an f-string containing `# keybind-group:`);
  only a line of its own counts now.
- Also fixed before release: while a picker asks a question ("kill this session? y kills
  it, any other key keeps it"), `Enter` switched to that session and `j`/`k`/`Ctrl+j`/`k`
  moved off it; now every key but `y` just answers no. `Ctrl+a Space Space` (the
  launcher's palette) and `Ctrl+a ?` took about 5 s to open: the key search read the
  plugins' compiled programs in `bin/` whole, looking for annotations; it now skips any
  file with a NUL byte near its start, and the launcher's palette reads only tmux's
  tables (under a second).

## v1.23.0-nightly -- 2026-11-08

## 2026-11-08 (Vyom's keys grouped per tool; no numbers on tabs)

- **The keybinding search groups Vyom by tool.** `keybind-search.py --json` tags every
  Vyom key with its tool, so mudra (`Super+Shift+/`, Vyom 0.5.1) shows Vyom as one group
  with a section per tool (`Vyom · ganit`, `Vyom · tarang`…), and typing a tool's name or
  title ("ganit", "calculator") finds its keys.
- **No numbers on Vyom's tabs** (Vyom 0.6.3), bhava's category rail, dvara's dock or
  ganit's tape; `Ctrl+1..9` still switches tabs, and the tooltips say which key.

## 2026-11-07 (Alt+a jumps to a waiting Claude session)

- **`Alt+a` jumps to the Claude session waiting longest for you**, without the prefix,
  like clicking the "N waiting" capsule or `prefix a`; press it again for the next one.

## 2026-11-07 (Hindi and Marathi line up in tmux)

- **Rows with Hindi, Marathi or another Indian script no longer break** the screen in
  tmux: tmux now gives a vowel sign (the ा in का) no cell of its own, as kitty does, so
  borders and columns after such text stay where they belong. Before, narada's chat list
  showed stray `│` marks and pushed the conversation's bubbles out of line on any row
  with such text. Joined consonants (स्क) still differ between the two; narada handles
  them itself.

## v1.22.0-nightly -- 2026-11-06

## 2026-11-06 (Vyom: Tab switches a tool's tabs, F11 fullscreen, a new ganit)

- **Tab in a Vyom panel switches that tool's own tabs**, its main kinds (ganit's
  Calculate and Convert, smriti's All/Text/Images), the same as `Ctrl+1..9`; it no
  longer jumps to another Vyom tool, so the `cycle` list is gone from `config.toml`.
  dvara's numbered app actions moved to `Alt+1..9` to make room (Vyom 0.5.0, dvara 0.1.7).
- **F11 makes any Vyom tool fullscreen**, and back; each tool remembers it.
- **ganit 0.3.0, a calculator and converter that stay open**: `Enter` keeps the answer
  on a paper tape instead of closing the panel (`Esc` closes), a sum can carry on from
  the last answer (`+ 100`), and Convert is two-sided with From/To amounts, nine
  coloured kinds and a saved list.

## v1.21.3-nightly -- 2026-11-06

## 2026-11-06 (kitty keeps its own colours)

- **kitty no longer follows the desktop's theme**: it uses kitty's own default colours,
  whatever theme the desktop switches to. `kitty.conf` doesn't include varna's file any
  more; its font, size and transparency are its own, as before.
- Without varna, the bar's fallback now fills in every colour its template uses (the
  Neon edge colours were left as raw `{{teal}}`-style text before).

## v1.21.2-nightly -- 2026-11-06

## 2026-11-06 (the bar goes Neon edge)

- **Waybar, Neon edge**: dark glass capsules, each with a thin outline and soft glow in
  its own colour: clock blue, network teal, system peach, quick settings pink, docker
  sky, phone green, caffeine peach, bluetooth blue. Icons inside take the same colours:
  brightness yellow, volume blue, battery green (yellow when low, red when critical).
- **Only the active workspace follows the theme's main colour**: its number and apps in
  the accent, underlined, with no fill; occupied workspaces in silver, empty ones dim.
  Every other colour is fixed and means one thing, in every theme.
- The docker icon is a size bigger.
- Download and upload speeds each have their own colour, arrow and number: download green, upload peach.
- Every capsule has the glowing outline in its own colour: caps and num lock yellow (brighter while locked), power red, as well as the rest.
- The clock capsule glows in its bell's yellow, and the workspaces capsule in the theme's colour, like the active workspace's underline. The date is as bright as the time.

## v1.21.1-nightly -- 2026-11-05

## 2026-11-05 (narada 0.10.0: tag people on WhatsApp by name)

- **narada 0.10.0**: `@` while typing on WhatsApp lists who you can tag, by name,
  and tags show as names everywhere (the name you saved, else theirs, else the number).

## v1.21.0-nightly -- 2026-11-05

## 2026-11-05 (every corner is rounded; narada 0.9.0)

- **Every corner is rounded, in every tool**: a rule now, in `CLAUDE.md`, `AGENTS.md`
  and vishvakarma's `tool-identity` skill. Fixed drishya's video area and bars, nada's
  slim bar, kosha's and vesha's tree lines, ekatva's rows and every website's callouts.
  tmux's own pane borders can't be rounded: it has no such option.
- **narada 0.9.0**: react on WhatsApp, and other people's reactions show; scheduled and
  queued mail shows its tables and formatting; the message you're on has a heavy rounded
  frame and a `▶`.
- kosha 0.5.1, vesha 0.3.4, vishvakarma 0.4.1.

## v1.20.2-nightly -- 2026-11-04

## 2026-11-04 (charging shows at once; vaikhari 0.4.1; urja 0.1.4)

- **Plugging the charger in shows at once on the bar.** Waybar's battery module only
  looked every 60 seconds. `battery-limit-watch.sh` already hears the kernel's
  power_supply events, and it now has Waybar look on each one (and again 2 seconds
  later, as the battery's status can trail the charger's). Waybar's own check runs
  every 10 seconds as a fallback. "Full" and "plugged in" get the charging icons.
- **urja 0.1.4**: the battery panel stays true while it's open (2 seconds), without
  disturbing the reminder slider. It used to show only how things were when it opened.
- **vaikhari 0.4.1**: an independent review of 0.4.0 found 17 problems, two of them
  serious: Retry could post to LinkedIn twice, and `Ctrl+S` could approve a popup
  that opened while you typed elsewhere. All fixed, each with a test.
- **sangam 2.4.2**: `--version` was still 2.4.0.

## v1.20.1-nightly -- 2026-11-03

## 2026-11-03 (narada 0.8.0; Zen goes in)

- **narada 0.8.0**: your chat message shows the moment you send it, and WhatsApp
  read receipts wait in a queue until they've really gone out.
- The Zen default browser and the `xdg-open` note, from 2026-10-28, were still
  uncommitted. They're in now.
- The audit's drishya question: 446 MB wasn't a leak. It fell to 286 MB by itself
  and stayed flat at idle.

## v1.20.0-nightly -- 2026-11-03

## 2026-11-03 (a full check of the desktop; every tool gets a logo and a shloka; vaikhari 0.4.0)

- **Every tool has a logo and a shloka**: one real Sanskrit verse, each checked
  against a source (nine needed corrections), at the top of its README and
  website. It's a rule for every agent now, through vishvakarma's new
  `tool-identity` skill, with two more for their screens: colour that means
  something, and forms that open read-only so stray typing changes nothing.
- **vaikhari 0.4.0**: `vaikhari web` in the browser, capsules and real images
  on the approval screen (kitty draws them sharp even inside a tmux popup), a
  Settings tab for LinkedIn, and `Tab` no longer sticks in the editor. Approving
  an agent's post used to ignore the time and any network you'd unticked in the
  browser: it posted to all of them at once. Fixed. A real post went out through
  it on both networks.
- **vishvakarma 0.4.0**: the `tool-identity` and `post-about-tool` skills
  (posts carry an image and emojis; terminal tools are shot in their own big
  terminal, on demo data). **sangam 2.4.1**: its keys' wording.
- **nauka and pattan** had lost their `~/.local/bin` links: `kosha install` put
  them back. vaikhari's schedule service is running.
- **Checked, on the running desktop**: all failed units, boot time (22 s), the
  journal, crashes, memory, `sway -C`, the tmux config, every shell and Python
  script, all MCP servers, every tool's own tests, and every Vyom panel opened
  on a private headless screen. Two things it found are in
  `docs/TROUBLESHOOTING.md`: Wi-Fi firmware resets and a WirePlumber crash.

## 2026-11-02 (user services find ~/.local/bin; approvals redesigned)

- **The keybinding search was empty for tmux and everything else but Sway.**
  Vyom runs as a user service, whose PATH lacked `~/.local/bin`, so mudra
  couldn't find `keybind-search.py` and fell back to Sway's keys alone.
  `~/.config/environment.d/50-local-bin.conf` now adds it for every user
  service, and Vyom adds it for itself too.
- **The bar disagreed with narada**: `bar-events` was still the process from
  before the rename, watching the old folder. Restarted; the counts match.
- narada, sangam and vaikhari share a new approval screen. narada's AI requests
  queue in each place and it no longer sends notifications; sangam's popup no
  longer flickers. mudra opens at once.

## 2026-11-02 (five tools renamed, and narada is quiet)

Five tools take names from Hindu mythology and culture: suchana is
**akashvani** (the voice from the sky), kaushal is **vishvakarma** (the divine
craftsman), anumati is **dvarapala** (the guardian at the door), sandesh is
**narada** (the divine messenger) and prasar is **vaikhari** (speech spoken
aloud). Keys are unchanged; units, plugins, MCP servers and docs carry the new
names. `kosha update` (v0.5.0) moves installs over, each tool moves its own data
on first run (narada's WhatsApp link and sign-ins included), and
`/usr/local/bin/anumati` stays as a link to dvarapala. ekatva still sends
`via: "anumati"` to the phone, so phones on older builds keep working.

narada no longer sends desktop notifications for new mail, chat or WhatsApp
(`notify = true` brings them back); the tmux capsule shows what came.

## 2026-11-02 (darshan: the PDF and image viewer, in tmux)

New tool, [darshan](https://github.com/Theyashsawarkar/darshan): PDFs, images and
Markdown in a tmux popup (`prefix v`), with vim keys, a search across the system
with a live preview, zen mode (`z`), and an MCP server (through kaushal) so an
agent can show you a file and you can ask it about what you're reading. It is the
default for PDFs and JPEG, PNG, GIF, WebP and BMP images; swayimg stays for the
formats darshan doesn't read (TIFF, AVIF, HEIC, SVG). `tdf` was tried first and
draws nothing inside tmux.

## 2026-11-02 (anumati 1.5.0: the window goes when you answer)

- **anumati's approval window closes as soon as you answer**, instead of
  staying up until the commands finish: the commands run on with no window
  and the agent does the waiting. A failure now reaches you through the
  agent. `Ctrl+H` hides the window at any time (in the keybinding search);
  hiding isn't an answer, so an unanswered request expires as denied.

## 2026-11-02 (WhatsApp in sandesh, its own capsule)

- **WhatsApp capsule**: sandesh now links WhatsApp too, and its unread
  chats get their own green capsule (`󰖣 N`, @sandesh_whatsapp) next to
  the mail and chat one, so a WhatsApp message is never mistaken for mail
  or Google Chat. A click opens sandesh on its WhatsApp tab; no capsule
  while WhatsApp isn't linked.

## 2026-10-28 (kaushal's app on prefix A)

- **`prefix A` opens kaushal** (v0.2.0) in a popup: every skill, tool and
  agent in three tabs; read, edit and create skills, test a tool (start
  it, list its tools), sync, doctor, turn a skill or tool off for every
  agent. Also "kaushal" in the launcher, and `kaushal ui`.
- Its 17 keys are in the keybinding search (`keybind-search.py` scans
  `~/.local/share/kaushal/kaushal`); docs/KEYBINDINGS.md and the Tools page
  list it.

## 2026-10-28 (prasar: posts to X and LinkedIn)

- **prasar, prefix B**: a new tool ([prasar](https://github.com/Theyashsawarkar/prasar),
  a tmux plugin and kosha package): write a post once and see it as X and
  LinkedIn will show it, side by side; post it, schedule it or keep a
  draft. Free: LinkedIn posts through its own API (set up once with
  `prasar auth linkedin --setup`), X opens in the browser with the post
  filled in for your click (X's API costs money per post).
- **Agents** get it through kaushal (`prasar mcp`): they can draft and
  propose posts; every one waits for your approval in a popup.
- Scheduled posts go out with `prasar service install`.
- The keybinding search knows three more verbs (post, schedule, decline)
  for prasar's keys.

## 2026-10-28 (kaushal's website; how it works in Vayu)

- **kaushal has a website**, [theyashsawarkar.github.io/kaushal](https://theyashsawarkar.github.io/kaushal/),
  like the other tools: how it works, and why (seven decision records).
- **docs/AI-TOOLS.md** explains how kaushal works in Vayu: from install to
  an agent's first message, where each piece lives, how to add a skill or
  tool. **Troubleshooting** has "an agent doesn't have a Vayu tool or skill".

## 2026-10-28 (kaushal: every skill and tool, in every agent)

- **[kaushal](https://github.com/Theyashsawarkar/kaushal)**, a new kosha
  package: Vayu's skills and MCP tools for every AI agent. `kaushal sync`
  gives anumati, ekatva, sandesh and sangam to Claude Code on every vesha
  account (the second account had none), Codex, opencode and Gemini CLI,
  and links the skills where each reads them. `kaushal.service` joins the
  login `UNITS`; kosha syncs on install and update.
- **The `dsr` skill**: ask any agent for a Daily Status Report and it
  builds the day from your commits and sends a real HTML table through
  sandesh (which can now send HTML) as a reply-all in your DSR thread.

## 2026-10-28 (Zen is the default browser)

- **Links and HTML pages open in Zen**, not Chrome: `mimeapps.list` points
  every web type (`http`, `https`, `text/html`, `xhtml`…) at `zen.desktop`,
  so `xdg-open`, apps and AI agents all land in the same browser.
  `chrome://` links still open Chrome.
- **AI agents open pages in the system's default browser**, whatever it is:
  the global Claude notes (`claude/.claude/CLAUDE.md`) say to use
  `xdg-open`, never a specific browser.

## 2026-10-28 (kosha: fetch, and every tool in it)

- **`kosha fetch`** (kosha 0.4.0) shows what's new on GitHub next to what
  you have, without changing anything; `kosha update` then installs.
- **pramana and sandesh are kosha packages** and in Vayu's install list,
  so a fresh install gets the polkit password prompt (sway already styles
  it) and mail and chat. sandesh's first releases are tagged (v0.1.0,
  v0.2.0).
- **Every tool's website links every other**: drishya, sandesh, pattan,
  nauka, pramana and ekatva joined the family list; pattan and nauka got
  websites.

## 2026-10-28 (anumati: commands as you, not just root)

- **anumati 1.4.0** takes commands an agent can't run itself, not just
  root ones: `"as": "user"` (with a `cwd`) runs as you, outside the
  agent's sandbox, approved with a click. The window marks every command
  ROOT (red) or YOU and asks for the password only when a ROOT one is
  ticked. The global agent notes (`claude/.claude/CLAUDE.md`), CLAUDE.md,
  AGENTS.md and docs/AI-TOOLS.md now point agents at it for both.

## 2026-10-27 (ekatva: the phone, set up and for agents)

- **ekatva runs as a session service.** `ekatva.service` joins the
  `UNITS` that `sway-session.sh` starts (the unit is ekatva's own, linked
  from `~/personal/ekatva`). KDE Connect and doot stay until ekatva covers
  everything they do.
- **Keys:** <kbd>Super</kbd>+<kbd>o</kbd> opens the ekatva window (phones, the
  action log, caffeine), <kbd>Super</kbd>+<kbd>Ctrl</kbd>+<kbd>o</kbd> opens it
  on pairing. The window's own keys are in the keybinding search
  (`keybind-search.py` scans its `keys.ts`; `undo` joins the verbs).
- **Agents:** `ekatva mcp` is registered with Claude Code; see
  docs/AI-TOOLS.md. An SMS or a call asks you first.

## 2026-10-27 (~ on a 60% keyboard)

- **Shift+Esc types `~`.** A 60% keyboard has no `` ` ``/`~` key (it shares
  Esc), and many (like the BY Tech one) send a plain Esc for Shift+Esc, so
  `~` couldn't be typed at all. Every keyboard now uses Vayu's keymap
  (`sway/.config/sway/xkb/vayu.xkb`): US, with `~` on Shift+Esc. Esc alone
  is unchanged; nothing was bound to Shift+Esc.

## 2026-10-27 (tmux bar: unread mail and chat)

- **A mail and chat capsule** on the tmux bar: `󰇮 3` unread mail threads
  in your inbox and `󰭹 2` chats (spaces and DMs) with unread messages, from
  sandesh, each shown only when there are any, next to the PR capsule.
  Clicking the mail count opens sandesh on mail, the chat count on chat
  (`sandesh --tab chat`, new in sandesh).
- It follows sandesh's local copy, never polling Google: bar-events watches
  sandesh's database, which changes when a sync brings something or you
  read it (in sandesh, `sandesh mail read`, or an agent through `sandesh
  mcp`), and asks `sandesh status`. Within about a second either way.
- Colours from the theme: varna 0.1.12 adds tmux's `@mail` and `@chat`
  (a theme's yellow and teal unless it sets its own).

## 2026-10-27 (PR capsule follows sangam; sangam for AI agents)

- **The PR capsule shows the account you're looking at.** It counted every
  signed-in account (your personal PRs showed while you worked on the work
  account), then only gh's active one, which ignored the account picked in
  sangam (`u`). Now it counts exactly what sangam shows: the account picked
  there (empty: all accounts), else gh's active one.
- **It never lags behind.** It recounts at once when the account changes
  (sangam's `u`, `gh auth switch`) and when sangam changes or reloads a PR
  (a merge, review or comment there or by an agent: sangam writes
  `~/.cache/sangam/changed`), again 30 s later (GitHub's search lags a
  merge by a few seconds), and every 2 minutes (was 5) for changes made on
  github.com. Merging the last open PR used to leave ` 1` up for minutes.
- If a lookup fails (offline) right after a switch, the capsule clears
  instead of showing the previous account's numbers. tmux's `@gh_account`
  says whose numbers are shown (`gh-review-count --account` prints it).
- **sangam is an AI tool** (v2.1): `sangam mcp` (MCP server) and `sangam
  call <tool> [json]` let agents list, read and diff your PRs, and comment,
  review or merge after you approve in a tmux popup (`y` / `n` / `e` edits
  the text). Register it once: `claude mcp add --scope user sangam -- sangam mcp`.

## 2026-10-27 (Super+s: full screenshot; screen recording upgrade)

- **Super+s takes a full-screen screenshot** (saved to
  `~/Pictures/Screenshots` and copied), the partner of Super+Shift+s for a
  region. It used to switch the container to the stacking layout, which
  put a title bar on every window; that layout no longer has a key
  (Super+w still toggles tabbed).
- **No Print-key bindings**: Print and Super+Print are gone (a 60%
  keyboard has no Print key); screenshots are Super+s (full) and
  Super+Shift+s (region).
- **Screen recording (Super+r full, Super+Shift+r region, same key
  stops)**: now records the system's sound (what you hear, not the mic),
  encodes on the GPU (VA-API; the CPU's libx264 only when the GPU can't,
  logged), shows a red `● REC 00:42` capsule in the bar while it runs
  (click it to stop), and on stop copies the file, ready to paste into
  chat or mail. "Saved" waits until the file is fully written.

## 2026-10-27 (pattan and nauka: ports and Docker tools)

- **pattan, prefix P**: a new tool ([pattan](https://github.com/Theyashsawarkar/pattan),
  a tmux plugin and kosha package) for the ports your dev servers listen
  on: the app (vite, next, express...), the project, whether it answers
  and its page title, the tmux pane it runs in; Enter opens
  `localhost:port` in the browser. It also lists every listening port,
  Docker's published ports and tunnels (ngrok, cloudflared, tailscale
  serve/funnel, ssh -R, localtunnel, bore), and `t` shares a port through
  one. A click on the dev servers capsule (`󰒋 5`) opens it.
- **nauka, prefix D**: a new tool ([nauka](https://github.com/Theyashsawarkar/nauka))
  for all of Docker: containers (with the volumes and networks each is
  attached to, logs, stats, env, inspect, files; start/stop, restart,
  pause, shell, remove), compose projects (up, down, build, pull, logs),
  images, volumes, networks and disk use with pruning. Deleting always
  asks first. A click on the Docker capsule opens it.
- The keybinding search knows a few more verbs (build, connect,
  disconnect, follow, pause, pull, restart) for Docker's keys.

## 2026-10-27 (tmux bar: dev servers, your PRs, clickable usage)

- **Capsules in a steady order**: the ones that come and go sit on the
  left, shortest first (Docker, dev servers, PRs, Claude waiting); the
  always-there Claude usage capsule is last, at the far right. The Docker
  capsule is clickable (range `docker`), ready for its tool.
- **Dev servers: the server icon and a count**: the ports capsule shows
  `󰒋 5` (how many ports your dev servers have open) instead of the port
  numbers. Clicking it opens the server in the browser, or asks which when
  there are several (`dev-ports --open all`, a Vyom picker that shows each
  server's kind).
- **Your open pull requests**: the PR capsule now also shows your own open
  PRs (` 5`) next to the ones waiting for your review (`󰊤 1`), each only
  when there are any, for the GitHub account `gh` has active
  (`gh auth switch` changes it); `gh-review-count` sets `@gh_prs` too. A
  click still opens sangam.
- **Claude usage capsule opens vesha**: clicking `✳ work 72%` opens vesha
  in a popup, like `prefix C`.

## 2026-10-27 (no lock key)

- **Super+Escape no longer locks the screen**: the binding is removed.
  The screen still locks on the idle timeout and before sleep.
- **Waybar: Bluetooth in its own capsule.** It was squeezed into the
  network capsule next to the speeds; now it's a separate capsule just
  left of the network one, shown only while a device is connected, with
  just the icon (the device and its battery are in the tooltip). The
  speeds have a gap between each arrow and its number. Caffeine's "on"
  capsule lost its glow; its peach border is enough.
- **Bluetooth pairs once.** bluez left the adapter non-pairable, which
  also makes it non-bondable: devices connected with a key that was never
  stored, so they showed "Trusted, not Paired" and had to pair again every
  time. `system/apply.sh` now sets `AlwaysPairable = true` (and
  `FastConnectable = true`) in `/etc/bluetooth/main.conf` and restarts
  bluetooth. Pair each device once more; after that it reconnects.
- **Bluetooth icon follows the theme**: it's in the accent colour now
  (was a fixed green), in a capsule like every other.
- **Each audio output keeps its own volume** (new `wireplumber` package):
  the buds come back at the volume you left them at, and disconnecting
  them returns the speakers to theirs. WirePlumber already saved a volume
  per device; Bluetooth "hardware volume" let the headphones override it
  with their own on connect, so it's off for the headphone roles. The
  headphones' own volume buttons no longer move the laptop's volume.

## 2026-10-26 (sandesh: mail and chat in tmux)

- **Bigger popups**: every popup (`@popup_width` / `@popup_height`, and
  extrakto's to match) is now 96% × 94% of the pane area, up from 90% × 88%,
  so sandesh and the other tools get more room.

- **sandesh** (github.com/Theyashsawarkar/sandesh, its own repo): Gmail
  and Google Chat in the terminal, laid out like sangam. `prefix e` opens
  it as a popup (through `popup.sh`, like sangam); `sandesh` works in any
  terminal. With no Google credentials yet it opens a setup screen that
  takes the OAuth client and signs you in. `sandesh mcp` lets Claude read,
  draft and (after your OK in a popup) send mail and chat.
- TPM installs it like sangam (`set -g @plugin 'Theyashsawarkar/sandesh'`);
  its plugin runs the `sandesh` on PATH, or builds its own copy with Go the
  first time.

## 2026-10-24 (drishya: a video player like nāda)

- **drishya** (github.com/Theyashsawarkar/drishya, its own repo, in
  `~/.local/share/drishya`): nāda's sibling for video. YouTube search with
  related videos after, your `~/Videos` in columns with episodes in order,
  and any link (`o`): HLS/DASH from any server, files over HTTP, sites
  yt-dlp plays; a server that wants a login gets a sign-in panel (kept in
  memory, or the keyring if you ask). The video plays inside the window
  (libmpv), with resume, history, downloads with subtitles, a mini player,
  and nāda's vim keys.
- `Super+y` opens it (the key raga had). It runs as the `drishya` user
  service from sway-session.sh's `UNITS` (`vayu-logs drishya`); sway
  floats it centred at 80% of the screen, and its mini player (`z`) in the
  bottom-right corner, sticky, sized in ppt so any screen works. (The first rule used a
  title lookahead that sway never matched, so drishya opened tiled across
  the whole screen: now one rule floats every drishya window, and the mini
  player's rule after it overrides size and place.)
- Video files and HLS playlists open in drishya (mimeapps.list); audio
  files stay with mpv. The keybinding search lists its 64 keys (mudra
  0.3.2 colours them); kosha's registry and the install manifest have it;
  libsecret joins the package list (for remembered logins).

## 2026-10-24 (Super+y and Super+Shift+y removed)

- The YouTube search keys (raga: music into nāda, video into mpv) are gone:
  nāda searches YouTube itself, and videos get their own player next.
  Super+y and Super+Shift+y are free.

## 2026-10-24 (default apps: no more PDFs and images in a browser)

- PDFs and images opened in Brave, web links in Chrome, some HTML in Zen.
  Now: PDFs and EPUBs in **zathura** (new, `zathura/` package: vim keys,
  fitted to the width, selections to the clipboard, and the theme's
  colours through varna 0.1.10, pages recoloured to match; Ctrl+r shows
  the original), images in **swayimg**, video and audio in **mpv**,
  folders in kitty, and every link and HTML page in **Chrome**.
- Gotcha: zathura's `include` expands no `~` and is relative to the
  zathurarc, so it's `include ../../.local/state/varna/zathurarc`.

## 2026-10-24 (mpd: this machine only)

- MPD listened on every network interface (`*:6600`): anyone on the same
  Wi-Fi could control it, browse the library and make it fetch URLs. It
  now listens on its socket (what rmpc and nada use) and localhost only.
- `restore_paused`: a song playing at shutdown comes back paused, rather
  than starting by itself at the next login.

## 2026-10-24 (Do Not Disturb lets critical notifications through)

- DND hid everything, the "battery at 3%" warning included. Critical
  notifications now show in DND (still without a sound); everything else
  stays hidden and goes to the history as before. Tested headless: a
  normal notification left the screen unchanged, a critical one showed.

## 2026-10-24 (pramana: a polkit agent)

- Apps that ask for admin rights the standard way (mounting a USB drive
  from a file manager, a settings change, `pkexec`) failed silently: sway
  brings no polkit agent and none was installed. pramana
  (github.com/Theyashsawarkar/pramana, its own repo) is one: a window in
  the same look as anumati's that shows what's asking and takes the
  password for polkit. Installed root-owned in `/usr/local`, running as the
  `pramana` user service, started from sway-session.sh's `UNITS`
  (`vayu-logs pramana`). It began inside anumati and became its own tool:
  anumati stays for AI agents' root commands.
- sway floats and blurs its window like anumati's; the keybinding search
  lists its keys (source Pramana, with mudra 0.3.1's colour and icon).

## 2026-10-24 (tmux: vim keys only, no arrows)

- No arrow binding left in tmux, for a 60% keyboard: the prefix-free
  `Alt+arrows` (focus) and `Alt+Shift+arrows` (resize) are gone, and so are
  tmux's own defaults (prefix arrows, `Ctrl`/`Alt`+arrows resizing,
  `Shift`+arrows scrolling the view). Prefix `h/j/k/l` moves between panes,
  prefix `H/J/K/L` resizes (repeating), prefix `-` and `\` split, as before.
  `Alt+arrows` reach the program in the pane again. A floating pane (tmux
  3.8's move table) is placed with `h/j/k/l`, `Alt+h/j/k/l` for half the
  window. The unbinds are in tmux.conf, so a reload clears them from a
  running server too.
- The session picker and the key search show `ctrl-j/k move` (fzf's own
  keys; no arrows needed), and both keys are in the keybinding search.

## 2026-10-24 (keybindings: quick, numbered, no conflicts)

Every keybinding on the system (608: sway, tmux, kitty, Zed, every Vyom
panel, nāda, vesha, vinyasa, anumati, the tmux popups) checked for keys
bound twice in one place, layers taking keys from the apps below them, and
long combos; then pressed for real in a headless sway.

- **Tabs**: every Vyom panel's tabs show their number (Vyom 0.4.0) and
  cycle with `Ctrl+Tab` / `Ctrl+Shift+Tab` (also `Ctrl+H`/`L`, `Ctrl+1..9`);
  `Shift+Tab` opens the previous tool. nāda's tabs take `Ctrl+Tab` and
  `Ctrl+0..5` too (nāda 0.1.5).
- **The keybinding search** (`Super+Shift+/`, mudra 0.3.0): type keys
  (`ctrl+h`, `super q`, `prefix s`) to see what they do; every word counts
  in any order ("tmux kill" found nothing); results ranked with the app on
  each row; app tabs numbered, most bindings first, none left out; key caps
  in the theme's colours (also Vyom's footers, which were Catppuccin).
- **sway takes no Alt combos from apps any more**: `Alt+Space` (screenshot)
  and `Alt+Shift+Space` (record) are gone (`Print` / `Super+Print`,
  `Super+r` / `Super+Shift+r` stay), the lock is `Super+Escape` (was
  `Alt+Shift+;`), and `Super+Shift+s` takes a region screenshot (no Print
  key needed). YouTube is two keys: `Super+y` music, `Super+Shift+y` video
  (music was `Super+Ctrl+Shift+y`).
- **tmux**: `Ctrl+Shift+1..6` removed: kitty keeps `Ctrl+Shift+<n>` for its
  own windows, so tmux never got them; `Alt+1..9` select windows.
- nāda's Downloads view: `R` retries (its `r` shadowed "cycle repeat").
- Tested: all 104 sway bindings fire exactly their own command (a logging
  copy of the config in a headless sway, every key pressed); every
  documented tmux binding is still live after the plugins load; every Vyom
  tab key in all six tabbed panels; no key bound twice in one context.

## 2026-10-24 (one look for every popup)

- Every floating surface now follows Vyom's panels (docs/ARCHITECTURE.md,
  "One look"): anumati's root approval window has Vyom's layout (mode pill,
  cards, key caps in the footer) in the varna theme, with readability
  checks a tampered theme can't get past (anumati 1.2.0); vinyasa and nāda
  use the same glass as the panels, one value in varna (`ui.glass`, varna
  0.1.9) where there were three (0.55, 0.62, 0.85); notifications use the
  interface font, not monospace; tmux popups and their fzf pickers are
  framed in the accent like the rest. sway gives anumati the same rounded
  corners and shadow as the other popups. Vyom's own `opacity` moved to
  varna (`ui.glass`).

## 2026-10-24 (stability and logging pass)

A full audit of the running system (failed units, journal errors, core
dumps, every script, every long-running piece). What it found and fixed:

**Could lose work or data**
- The lid power-off hook powered off after *any* wake with the lid closed,
  without checking that 30 minutes had passed: a USB keyboard, a dock or AC
  plugged in waking it a minute after closing the lid meant an immediate
  power-off. Last night's five lid-shut wakes only survived because the lid
  read "open" for a moment after resume. Now the close time is kept across
  wakes (`/run`), each sleep arms the RTC for what's left, and it powers off
  only once the full timeout has passed. Needs `system/apply.sh`.
- phone-events' "Undo" put the previous clipboard (maybe a password) in
  `wl-copy`'s argv, readable by any user in `ps`: it goes on stdin now.
- update-check's tools notification (and the `kosha update` window it opens)
  was killed as soon as the check itself finished: systemd ends a unit by
  killing its whole cgroup. It waits for it now, and the update window runs
  as its own transient unit.

**Silently broken**
- mako.service failed every login: sway started its own mako as well, and
  whichever came second couldn't own the D-Bus name. mako is only its unit
  now, restarted on a crash.
- systemd ignored every `*.service.d` drop-in here: stow links the folder,
  and systemd skips a symlinked drop-in folder. mpd's `prepare-dirs.conf`
  never applied. They're in `STOW_REAL_DIRS` now.
- At logout, `graphical-session.target` could refuse to stop (a portal's
  start job queued), leaving the portals and kdeconnect running with no
  compositor: luminous crash-looped into its start limit, kdeconnect dumped
  core. sway-session.sh now unsets the display first and retries the stop,
  and clears failed units at login.
- The lock from the power menu and quick settings used plain swaylock with
  fixed colours, not `vayu-lock` (the theme). And the lock screen's font
  never applied: swaylock keeps the quotes around `font="..."`.
- raga's `player_command` pointed at a removed rmpc script.
- The screen recorder could SIGINT an unrelated process (a stale pid in a
  fixed /tmp file), said "started" when wf-recorder had failed, and asked
  on stdin which output to use with two monitors. The screenshot script
  said "captured" when grim failed.

**Crash resilience**
- waybar, vyom, nāda and the clipboard history (cliphist) were bare sway
  `exec`s: a crash left them gone until the next login. Each is a user
  unit now, and every long-running unit restarts with backoff (2 s up to
  60 s, no start limit). sway-session.sh starts them all, after the
  environment import they used to race.
- bar-events: tmux calls had no timeout on its main loop; `docker events`
  and `iw event` weren't restarted when they exited; `gh-review-count` could
  pile up on a hung network (and `gh api` got a timeout).
- phone-events: a watcher thread that died left the service "active" but
  deaf; now the service exits and systemd restarts it.
- battery-warning-dismiss exited 0 when its udevadm monitor ended, so
  `Restart=on-failure` never brought it back.

**Logging**
- One convention: diagnostics to stderr, routed to the journal under the
  tool's name; `vayu-logs` reads it (`vayu-logs`, `vayu-logs <tool>`,
  `--list`, `-f`). Scripts tmux runs (whose stderr `run -b` dropped) send
  it to the journal themselves. vyom 0.3.2 and nāda 0.1.3 log tracebacks
  for anything uncaught and start their daemon as a unit; nāda's background
  errors were being lost to a `NameError`. The audio idle inhibitor's
  "IDLE INHIBITED" stdout chatter (174 lines an afternoon) is dropped.
  See docs/ARCHITECTURE.md and docs/TROUBLESHOOTING.md.

**Hardening and cleanup**
- The Wi-Fi regulatory country is detected from the timezone (was fixed
  to IN); phone-status builds its JSON with jq and escapes the tooltip;
  OSD and wallpaper locks moved from /tmp to the runtime dir;
  fetch_wallpaper skips a stale sway socket; rmpc-hide.sh and
  toggle-popup.sh (unused) removed, stale nwg-bar/ai references fixed.

## 2026-10-24 (tmux bar: solid means "look here")

- The tmux bar filled every capsule with its own colour, about 12 at once,
  and themes have 6 to 8, so capsules collided: in Rosé Pine the current
  window and the Claude usage capsule were the same teal. Now, like
  waybar's pills, only "look here" capsules are solid (the session and its
  prefix / copy-mode states, the current window, Claude waiting, usage at
  its limit) and the rest are soft pills: a dark fill with the icon in its
  colour (other windows, usage, PRs, dev servers, docker). Usage high is a
  warm-tinted pill. Colours come from varna 0.1.8, which keeps the solid
  ones apart in every theme (and tests it).
- waybar's docker and phone capsules used fixed Catppuccin colours whatever
  the theme; they read the theme's palette now.
- Why the docker capsule was gone: no container was running. The laptop
  rebooted on 2026-10-23 and the four compose containers have
  `restart: no`, so they stayed stopped; both bars hide the capsule at 0.

## 2026-10-24 (every command in tmux was 35 ms slower)

- Every process started inside tmux loaded GTK 4 first: `/bin/true` took
  35 ms instead of 0.75, a new pane's zsh 0.61 s instead of 0.24, and the
  `claude-tmux seen` hook on every pane switch 240 ms instead of 24. The
  tmux server had been started from a kitty that dvara launched, and Vyom
  passed its `LD_PRELOAD=libgtk4-layer-shell.so` (which only Vyom itself
  needs) on to everything it started. Fixed in Vyom 0.3.1; tmux.conf also
  drops that preload from its environment on load, for a server started
  before the fix.

## 2026-10-24 (Vyom tabs: one set of keys)

- Every Vyom panel with tabs switches them the same way, from the keyboard:
  `Ctrl+H` / `Ctrl+L` for the previous / next tab (vim's left/right, beside
  `Ctrl+K` / `Ctrl+J` for up/down) and `Ctrl+1..9` by number. Before, each
  tool had its own: bhava `Ctrl+0..9`, mudra `Ctrl+1..9`, smriti `Ctrl+1..5`,
  raga `Ctrl+M`, tarang `Ctrl+H` (a toggle). Vyom 0.3.0 draws the tabs; bhava,
  mudra, raga, smriti and tarang 0.2.0 use them. `docs/KEYBINDINGS.md` says so.
- ganit 0.2.0, the calculator, redesigned: one big answer that says how qalc
  read the input, the other forms on `Alt+1..4`, and a Convert tab (an
  amount in every pinned currency or unit at once, rate age always shown,
  `Ctrl+R` updates rates). Fixes `18% of 3897` (was `rem(18, 1 B)`),
  half-typed input showing a wrong answer, `₹9492.5546` money, and rates
  that were 3 days old without saying so.
- The keybinding search skipped nothing in `~/.local/share/vyom/plugins`, so
  while a tool was `kosha link`ed its `<name>.kosha-release` copy listed the
  old keys beside the new ones; it skips those now (Vyom 0.3.0 does too).

## 2026-10-24 (no more repeated locks after waking)

- After a night of lid-shut wake/sleep cycles, the screen kept locking again
  about a minute after each unlock (five locks in a row this morning). The
  lock hooks ran swaylock without `-f`, and swayidle `-w` waited for it to
  exit, i.e. until unlock. logind's 5 s sleep delay ran out (every suspend
  started exactly 5 s after "Suspending..."), and swayidle queued the next
  sleep's hook, so each sleep cycle came back as one more lock. Both
  `idle/config` (15-minute lock) and `idle/lock-on-sleep` now use
  `vayu-lock -f`: swaylock forks once the screen is locked. The same wait
  also kept the main swayidle from turning the screen off or suspending
  while locked; that works again now.

## 2026-10-21 (popups follow the theme)

- Popup frames are visible in every theme: fzf's inner boxes (the session
  switcher's list, preview and keys), lazygit's panels, btop's boxes and
  vesha's panels use the theme's new `frame` colour (varna 0.1.7) instead
  of `line`, which vanished on glass in Rosé Pine. Faint hints (the keys
  popup's header) are brighter.
- lazygit's popup takes the theme (tmux sets `LG_CONFIG_FILE`: popups don't
  get zsh's environment); btop's popup runs with varna's config, so it
  follows the theme too.

- The session switcher (`prefix s`) and the keys popup (`prefix ?`) take
  their colours from the theme (varna's `VARNA_RGB_*` and palette.json):
  the current session in the accent, keys in the second accent. They were
  fixed to the old rose and gold.
- Also following the theme now, in their own repos: sangam 2.0.2 (the PR
  popup), vesha 0.3.1 (`prefix C`), nāda 0.1.2 (restyles live) and kosha 0.3.1.

## 2026-10-21 (tmux: Claude waiting, Claude limit and dev servers capsules)

- **󰚩 N waiting**: Claude sessions in other panes that finished their turn
  or ask for permission (Claude Code's hooks call `claude-tmux`; looking at
  the pane clears it). Click it, or `prefix a`, to jump to the one that has
  waited longest. The pane you're looking at never counts.
- ** account N%**: the active Claude account (vesha) and its 5-hour usage,
  green / yellow / red; it follows `vesha waybar`, so a switch shows at once.
  Shown with two accounts or more.
- **󰒋 :3000 :5173**: dev servers you're running (ports opened by your
  processes from inside a project folder, checked every 15 s by
  `dev-ports`); click a port to open it in the browser.
- Every capsule takes the theme's colours (varna 0.1.4: `@attention`,
  `@dev`, `@ok`/`@warn`/`@error`); clicks go through `bar-click.sh`.
- `claude-hooks-install.sh` registers the new hooks (Stop, Notification,
  UserPromptSubmit, SessionStart, SessionEnd) next to the keybinding check.

## 2026-10-21 (varna and vinyasa: one theme for every tool, and a settings app)

- [varna](https://github.com/Theyashsawarkar/varna), the theme engine (its
  own repo, a kosha package): one theme for sway, waybar, tmux, kitty, mako,
  Vyom and its tools, Neovim, the prompt, fzf, lazygit and the lock screen.
  `varna apply <theme>` switches all of them live; ten themes to start, your
  own with `varna new`, any tool can keep its own theme. Today's look is the
  "Vayu" theme, so nothing changes until you pick another (kitty now uses
  the theme's colours instead of its built-in black).
- [vinyasa](https://github.com/Theyashsawarkar/vinyasa), the settings app:
  `Super+,`. Theme (cards drawn in each theme's colours, accent, dark/light,
  transparency), theme editor, fonts, wallpaper, windows and gaps, and a
  per-tool page. Vim keys; they're in the keybinding search.
- Every config now takes its colours from the theme: waybar's style.css uses
  names (`@accent`...) and its config is generated from `config.varna`;
  tmux's bar uses `#{@accent}`-style variables; mako, kitty, sway, Vyom, the
  prompt, fzf (also the tmux pickers), lazygit and swaylock (through
  `vayu-lock`) include varna's files. The old values stay as the fallback.
- kendra's theme tile switches the theme's light/dark twin.
- `vayu-theme-ensure` runs before waybar and mako at login, so a missing
  theme file never keeps them from starting.

## 2026-10-21 (vesha: every Claude Code account, one key away)

- [vesha](https://github.com/Theyashsawarkar/vesha), a new tool in its own
  repo (replaces claude-swap): every Claude Code account signed in at once,
  each its own profile; `vesha switch` (or `Enter` in its switcher) changes
  the account every new `claude` uses, in any folder; a watcher warns near
  the usage limit and switches to the account with the most room at it.
- tmux: `prefix C` opens the switcher in a popup (sangam-style panes, vim
  keys, `?` lists them; they're in the keybinding search too).
- `install.sh` installs it with kosha (`KOSHA_PACKAGES`) and sets up its
  `claude` wrapper and `vesha.service`. Sign accounts in with `a` in the
  switcher, or `vesha import cswap` to bring claude-swap's across.
- The tools' websites list vesha in their footer.

## 2026-10-21 (kosha 0.2: a nala-like interface, help, tab completion)

- kosha 0.2.0: boxed tables, a plan and `[Y/n]` before changing anything,
  live parallel downloads, "What's new" after updates, `kosha help` /
  `kosha <command> --help`, and suggestions for typos. `kosha list` takes
  about 0.2 s.
- zsh: tab completion for kosha's commands and package names (`.zshrc`).

## 2026-10-21 (kosha: a package manager for Vayu's tools)

- New tool, its own repo: [kosha](https://github.com/Theyashsawarkar/kosha)
  (कोश, "treasury"), the package manager for Vayu's tools. `kosha list`,
  `install`, `update` (released versions, with each tool's changelog),
  `outdated`, `remove`, `pin`, `link` (develop in place), `doctor`.
- install.sh installs every tool through it: `setup_vyom`, `setup_apps` and
  `setup_anumati` are now one `setup_kosha`; the list is `KOSHA_PACKAGES` in
  packages/manifest.sh (was `VYOM_TOOLS` and `VAYU_APPS`). Existing installs
  were adopted as they are.
- At login, update-check.sh also asks kosha for tool updates and shows a
  notification with "Update now" (opens kitty running `kosha update`).
- vayu-verify runs `kosha doctor`.

## 2026-10-21 (vayu-elevate is now anumati, in its own repo)

- The root-approval tool for AI agents is now
  [anumati](https://github.com/Theyashsawarkar/anumati) (अनुमति,
  "permission"), its own repository, like every Vayu plugin. `install.sh`
  clones it into `~/.local/share/anumati` and runs its `install.sh`
  (root-owned into `/usr/local`); `ai/` is gone from this repo.
- `vayu-elevate` keeps working: `/usr/local/bin/vayu-elevate` is a link to
  `anumati`. New paths: `/var/log/anumati.log`,
  `~/.local/state/anumati/requests.jsonl`; the old logs stay where they were.
- sway's floating rule follows the window's new app id; the keybinding
  search lists its keys as "Anumati"; `vayu-verify` checks the install;
  Claude Code's global notes say `anumati`.

## 2026-10-21 (nāda: our own music player, replacing rmpc)

- New app, its own repo: [nāda](https://github.com/Theyashsawarkar/nada),
  cloned by install.sh (`setup_apps`, `VAYU_APPS` in packages/manifest.sh)
  into `~/.local/share/nada`, `nada` linked into `~/.local/bin`. It opens on
  the playing song's synced lyrics (Home, `0`), with the cover, singers,
  views and release age on the right; the queue (`1`) lines up what plays
  next like YouTube and is edited with vim keys; YouTube search (`3`);
  `D` downloads a YouTube song into `~/Music/YouTube` while it keeps
  playing. MPD stays the engine.
- `Super+Shift+M` now opens nāda (was rmpc); new `Super+Alt+Space` /
  `Super+Alt+.` / `Super+Alt+,` play/pause, next and previous without
  opening anything. Media keys already go through playerctl, which nāda
  answers over MPRIS. sway starts `nada daemon` at login.
- waybar: the music module right of the workspaces is now nāda's
  (`custom/nada`): moving bars and the title while playing, a pause sign
  when paused, a progress ring while downloading, gone when stopped. Click
  pauses, scroll seeks 10 s, middle click skips, right click opens nāda.
- raga (v0.1.2) plays music in nāda instead of `rmpc addyt`.
- rmpc removed: its stow package, `rmpc-toggle.sh` and its pacman entry.
- The keybinding search (`Super+Shift+/`) lists nāda's 47 keys (source
  "Nada", pink).

## 2026-10-19 (every Vyom popup the same size; key names instead of symbols)

- Every Vyom panel (apps, calculator, emoji, Wi-Fi, power menu, battery,
  `vyom dmenu` pickers...) now opens at one size, `width`/`height` in
  `[vyom]` of `vyom/.config/vyom/config.toml` (900 x 520 times scale 1.25),
  so switching tools never jumps. Quick settings (kendra) keeps its own
  size: it drops down from the bar's corner rather than popping up in the
  middle. Vyom 0.2.5.
- The power menu and battery are cards, not search panels: they keep their
  own, smaller size, as tall as their content. Panels are more see-through
  (`opacity = 0.62` in the Vyom config, was 0.82) so the blurred desktop
  shows through like glass. Vyom 0.2.6.
- No Vyom panel reads as a solid block any more: `blur_xray` is off for
  the `vyom` layer (it blurred only the wallpaper, so over a dark part of
  it a panel looked opaque) and `opacity` is 0.55, so every panel shows a
  blur of whatever is really behind it.
- Footer hints and buttons spell keys out (Ctrl+Enter, Shift+Enter, Esc,
  Backspace) instead of symbols like ⌃↵ and ⌫. Vyom 0.2.4 and the tools'
  next releases.

## 2026-10-19 (app launcher: 37 entries down to 17)

- Uninstalled what Vyom made redundant: Bluetooth Manager (blueman; setu
  replaces it), the NetworkManager applet with Advanced Network
  Configuration (tarang; `nmtui` stays for advanced settings), the Foot
  terminal (kitty is the terminal) and Qt6 Settings (qt6ct; Qt theming was
  never wired up). Off packages/pacman.txt too.
- Hidden from every launcher (dvara included), not uninstalled, because
  other packages need them: the three Avahi browsers (avahi: CUPS, MPD,
  PipeWire), the V4L2 webcam test tools (ffmpeg), xgps / xgpsspeed (gpsd:
  waybar), OpenJDK Console / Shell (Android builds), the KDE Connect app,
  indicator and SMS entries (doot replaces them; the daemon stays), Thunar
  Preferences and Bulk Rename. Each is a copy of its .desktop file with
  NoDisplay=true in xdg/.local/share/applications (delete one to show it
  again); ~/.local/share/applications is now a real directory
  (STOW_REAL_DIRS), so apps that add their own entries there don't write
  into the repo.
- Also uninstalled Beekeeper Studio (a SQL GUI nothing needs; off
  packages/aur.txt).
- Found doing it: `pacman -Rns blueman` also removed python-cairo, which
  urja's charge ring draws with (PyGObject's cairo support). Reinstalled
  and now listed explicitly in packages/pacman.txt.

## 2026-10-19 (wofi and nwg-bar replaced by Vyom and its tools)

- Every wofi popup and the nwg-bar power menu is now a
  [Vyom](https://github.com/Theyashsawarkar/vyom) tool, each its own
  repository named in Sanskrit (CLAUDE.md "Plugins"): **dvara** (apps,
  Super+D), **ganit** (calculator, Super+C), **smriti** (clipboard,
  Super+M), **bhava** (emoji, Super+.), **tarang** (Wi-Fi + hotspot,
  Super+Shift+W), **setu** (Bluetooth, Super+Shift+B), **doot** (phone,
  Super+Shift+O), **patra** (Docker, Super+Shift+D), **suchana**
  (notifications, Super+Shift+N), **raga** (YouTube, Super+Shift+Y /
  Super+Ctrl+Shift+Y), **mudra** (keybindings, Super+Shift+/), **urja**
  (battery, the battery capsule), **vishram** (power menu, Super+Shift+P),
  **kendra** (quick settings, Super+Q / the gear). Same keys as before;
  pressing one again closes its panel.
- What each gained over its wofi script, from the design review: live
  answers (ganit), a full preview with image thumbnails (smriti), a grid
  with recents and skin tones that types the emoji for you (bhava), live
  signal and inline passwords plus a hotspot QR code (tarang), battery
  levels and discovery while open (setu), live CPU/memory and logs
  (patra), on-screen notifications with their actions (suchana),
  thumbnails and music/video in one panel (raga), key caps and running
  the binding (mudra), health, cycles and wattage (urja), a countdown with
  cancel before reboot/power off (vishram).
- Vyom v0.2.0 is now the runtime for those repos: a plugin API, one shared
  panel (list, grid, card, preview, key hints), instant opening over D-Bus,
  and `vyom dmenu` for scripts. notification-actions.sh, phone-events.py's
  pairing dialog and update-check.sh's update prompt use `vyom dmenu`;
  keybind-search.py's own wofi front-end is gone (it feeds mudra with
  `--json`) and it now reads every Vyom tool's annotated keys (64 of them).
- install.sh clones Vyom to ~/.local/share/vyom/core and the tools
  (VYOM_TOOLS in packages/manifest.sh) to .../plugins/, updating them on a
  re-run; a machine with the older ~/.local/share/vyom clone is moved over.
  Vayu's settings for them: vyom/.config/vyom/config.toml (rewritten per
  tool: hotspot command, notification modes, the battery-limit file,
  swaylock, rmpc...).
- Removed: the wofi, nwg-bar and networkmanager-dmenu stow packages and
  packages, wofi-emoji, and the scripts they ran (wifi-picker.py,
  bluetooth-picker.py, phone-picker.py, docker-picker.py,
  notification-history.py, music-search.py, wofi-calc.sh,
  battery-limit-picker.py, nwg-bar-launch). Their behaviour moved into the
  tools, including the hard-won parts (raga keeps the before/after queue
  check, because `rmpc addyt` exits 0 on a failed download).
- Found along the way: this ProBook's battery reports charge_* and
  current_now, not energy_*/power_now, so time left was blank; urja and
  kendra handle both kinds of driver now.
- Troubleshooting: "Panels: a key or a bar click opens nothing".
- Panels are 25% bigger (Vyom v0.2.2: `scale = 1.25` in
  vyom/.config/vyom/config.toml; raise it for bigger, capped at 90% of the screen).

## 2026-10-19 (waybar polish: icon-only network, workspace chips)

- The connectivity capsule is just an icon and the speed: the wired-
  network glyph (Material "lan", like Lucide's network icon) or the Wi-Fi
  signal icon, at 150% so it reads at a glance; the network name and IP
  moved to the tooltip. Disconnected / Wi-Fi off show their own glyph in
  red.
- No divider lines inside the grouped capsules any more, spacing only.
- The power capsule is gone from the bar: quick settings (the gear,
  Super+Q) has the power menu and lock in its header.
- Workspaces are chips instead of underlined numbers: the focused one a
  filled mauve chip with its number and the icons of the apps in it,
  other occupied ones the number and icons in soft silver, empty ones a
  dim number, urgent ones red.
- One accent: Vayu's primary, Mauve #CBA6F7, is now the icon color across
  the bar (network, speed arrows, volume, brightness, battery, the bell,
  docker, caffeine, hotspot, the gear, now playing), text the base silver.
  Other colors only where they mean something: red for disconnected,
  muted, do not disturb and a critical battery, peach for a low one.
- The enlarged network icon was cropped on its right: a trailing space
  and more padding give the 150% glyph its room.
- Workspace chips were cramped: wider chips, more space between them and
  between the number and its app icons.
- The speed segment had a 177px min-width (against jitter as the numbers
  change length) that GTK centred the text in, leaving a gap after the
  icon. The values are now fixed-width in the format (monospace), so it
  neither jitters nor gaps.

## 2026-10-19 (a development tmux bar, a rearranged waybar, quick settings)

- **tmux status bar, for development.** No date or time any more (waybar
  shows them right above). Left: the session (now saying PREFIX / COPY
  while those are on), then the active pane's folder and git branch, "!"
  with uncommitted changes, "✓" when clean. Middle: each window with an
  icon for what it runs (nvim, lazygit, node, python, docker, ssh, btop,
  rmpc, else a terminal), ● on activity. Right: **"N to review"** (open
  PRs waiting for your review across every gh account; click it for
  sangam) and running containers, each only while there are any.
- Still no #() jobs in the status line: the branch is pushed by a zsh
  prompt hook (`tmux set -p @git`, one git call per prompt, only inside
  tmux), the review count by bar-events.py every 5 minutes through the new
  `gh-review-count` (finds a Homebrew gh, keeps the last value offline).
  Existing shells show the branch after `exec zsh`.
- Fixed while testing: commas inside a tmux #{?...} conditional must be
  written `#,`, or `#[fg=..,bg=..]` splits the conditional (it leaked raw
  "bg=#..." text and showed "0 to review").
- **Waybar rearranged** (from the design review): left, workspaces with
  an icon per app in them, and now playing (MPD; click pauses, right click
  opens rmpc; hidden when stopped). Middle, one capsule: notifications,
  time, date. Right, from temporary to permanent: indicators that only
  show while on (Caps Lock, hotspot, containers, phone, caffeine), one
  connectivity capsule (network, a connected Bluetooth device, speed), one
  system capsule (volume, brightness, battery), the ⚙ quick settings, power.
  Ethernet shows "Ethernet" instead of the IP (IP in the tooltip).
- Deduplicated: Num Lock, theme and wallpaper capsules are gone (theme and
  wallpaper are in quick settings); docker, phone and caffeine no longer
  sit on the bar while idle; Bluetooth shows only a connected device.
  An everyday bar is 8 capsules instead of 18.
- Waybar names a group's widget after the group ("group/system" is
  #system), so the clock group is "clockbox": "clock" collided with the
  clock modules and gave every segment its own pill.
- **Quick settings: Vyom v0.1** ([github.com/Theyashsawarkar/vyom](https://github.com/Theyashsawarkar/vyom),
  its own repo per the plugin rule), the first piece of the wofi
  replacement: a GTK 4 + layer-shell panel with Wi-Fi, Bluetooth, hotspot,
  do not disturb, caffeine, dark theme, new wallpaper and power profile
  tiles, volume and brightness sliders, battery and uptime, lock and power
  buttons. Opens from the ⚙ capsule or Super+Q in ~0.1 s (one resident
  process, `exec vyom daemon` in sway). Vayu's tiles drive Vayu's own
  scripts (vyom/.config/vyom/config.toml, a new stow package), so state
  stays shared with waybar and mako. SwayFX blurs it like wofi
  (`layer_effects "vyom"`).
- `install.sh` clones Vyom to ~/.local/share/vyom and links
  ~/.local/bin/vyom; keybind-search.py reads Vyom's annotated keys
  (source "Vyom").

## 2026-10-19 (Wi-Fi hotspot: share this laptop's internet)

- There was no way to start a hotspot on this desktop at all. New
  `vayu-hotspot` (on / off / toggle / status / clients / qr): a WPA2
  hotspot through NetworkManager, one connection "Vayu Hotspot", named
  "<hostname>-hotspot" with a generated password in three groups of four
  (easy to type on a phone; `--ssid` / `--password` change them). `qr`
  prints a code phones scan to join; `status --json` is for the bar and
  for Vyom.
- Works on other laptops: nothing is assumed about the hardware. It uses
  the first Wi-Fi device NetworkManager says can be an access point (or
  `--device`), refuses 5 GHz on cards without it, turns the Wi-Fi radio on
  if it's off, names a hardware switch block, and works without `iw`. A
  card that can't host says so, with the way around it (a USB adapter).
- Channel pinned to 6 (2.4 GHz) / 36 (5 GHz): left to choose,
  NetworkManager picked channel 13, which phones set to a US region can't
  see.
- Two firewalls stood in the way, both default DROP. New dispatcher hook
  `system/etc/NetworkManager/dispatcher.d/50-vayu-hotspot` opens them only
  while the hotspot is up (tagged rules, removed when it goes down):
  ufw's INPUT for DHCP (udp 67) and DNS (53) from the hotspot, without
  which a phone associates and then sits at "connecting" with no address;
  and Docker/ufw's FORWARD (in from the hotspot, replies back), without
  which nothing it sends gets out.
- Tested with a real phone (CMF Phone 2 Pro, Android 16, over adb): it
  sees "Ace-hotspot" on channel 6, joins with the generated password, gets
  10.42.0.201, Android marks the network validated and uses it as the
  default (not mobile data), 20/20 pings at 7 ms minimum, and the laptop's
  wlan0 carried 15 MB of its traffic. The first attempt is what found the
  INPUT rules missing. The phone was put back as it was (Wi-Fi off, test
  network forgotten).
- `clients` lists devices without root: associated stations from `iw`,
  their address from the neighbour table, their name from a reverse lookup
  to the hotspot's own DNS (dnsmasq knows it from the lease; the leases
  file is root-only). A device that switches Wi-Fi off without leaving
  stays in the station list for minutes, so stations silent for 90 s don't
  count.
- The hotspot takes the Wi-Fi card over (this Intel 8265, like most cards,
  can't host and stay on a network under NetworkManager), so it shares a
  wired or USB-tethered connection; it warns before Wi-Fi drops.
  Troubleshooting has three new hotspot sections.
- Waybar: a teal `custom/hotspot` capsule next to the network one, only
  while the hotspot is on: devices connected, and a tooltip with the
  name, password, devices and internet source. Click opens the Wi-Fi menu,
  right click turns it off. Refreshed by bar-events.py (signal 15) when
  NetworkManager's active connections change or `iw event` reports a
  device joining or leaving, plus a 30 s timer for devices that vanish.
- The Wi-Fi menu (wifi-picker.py) has "Start hotspot" / "Stop hotspot
  (N connected)" / "Copy hotspot password" rows.
- Fixed while testing: scripts started by waybar and wofi don't have
  `~/.local/bin` on PATH (sway's environment), so the capsule showed
  nothing until the scripts added it themselves.
- New packages: dnsmasq (NetworkManager's shared mode needs it), iw,
  qrencode, and gtk4-layer-shell (for Vyom, the coming wofi replacement).
- CLAUDE.md / AGENTS.md: a "Hardware: detect it, never assume it" rule.

## 2026-10-19 (the PR popup is now sangam, a command too)

- tmux-gh-pr became [sangam](https://github.com/Theyashsawarkar/sangam)
  v2.0.0: a pull request tool you run in any terminal, like lazygit
  (`sangam`; `sangam doctor` checks its dependencies), and still the
  prefix G popup here. It has its own logo, README, installer, Arch
  PKGBUILD and CI. The GitHub repo was renamed (the old URL redirects).
- tmux.conf pulls `Theyashsawarkar/sangam` and sets `@sangam-launcher`
  (popup.sh) and `@sangam-title`; the old `@gh-pr-*` options are gone.
  On an existing machine the next tmux load clones it
  (plugins-missing.sh); remove the old `~/.tmux/plugins/tmux-gh-pr` by
  hand. Your sections carry over from ~/.config/gh-pr to ~/.config/sangam.
- `install.sh` links TPM's copy to `~/.local/bin/sangam`, so the command
  and the popup are one install and `prefix U` updates both. On a machine
  set up before this: `ln -sfn ~/.tmux/plugins/sangam/bin/sangam
  ~/.local/bin/sangam`.
- keybind-search.py also scans tmux plugins' `bin/` dirs (sangam's keys
  live in its bin/sangam); `--check` passes, each key listed once.
- CLAUDE.md / AGENTS.md "Plugins": a new rule, a tool first when it can
  be one: something useful outside its host becomes a command anyone can
  install, with the host integration as one way to use it.
- Tested: prefix G with this tmux.conf on an isolated server opens sangam
  through popup.sh, its key sheet shows "or Ctrl+a G", prefix G closes it,
  and it leaves no state or tmux server behind.

## 2026-10-19 (site on phones; the PR popup is its own plugin)

- The website works on phones. The nav's eight links used to wrap into a
  tall sticky block; below 1024px they now fold behind a menu button
  (assets/nav.js; a link, Esc or a tap outside closes it). That also fixes
  "GitHub" wrapping alone onto a second row on ~900-1000px wide windows
  (checked every 20px from 860 to 1600: one row or the menu, never two).
- Nothing on the site is wider than a phone any more (checked at 320,
  360, 390 and 768px, every page): the hero's two halves dropped their
  desktop min-widths, the screenshot deck's peeking cards fan out by a few
  px instead of up to 70, the hero glow is clipped, the card grids never
  ask for a column wider than the screen, and long slash-joined words in
  the docs break. Page gutters are 1rem, the CTA buttons share a row, and
  the Stable/Nightly tabs fill the width (icons drop below 380px).
- Docs pages on a phone: the "On this page" sidebar is a folding card
  above the article instead of a full list (Changelog's 50+ entries
  pushed the article several screens down); picking a section folds it.
  On touch screens the copy button on code blocks is always visible.
- Desktop layout unchanged.
- The pull request popup (prefix G) moved to its own repository,
  [tmux-gh-pr](https://github.com/Theyashsawarkar/tmux-gh-pr) (v1.0.0),
  and tmux.conf pulls it with `set -g @plugin` like any TPM plugin. Vayu
  keeps its look through the plugin's options (`@gh-pr-launcher` =
  popup.sh, `@gh-pr-title`). tmux/.tmux/scripts/gh-pr.sh is gone.
- New rule (CLAUDE.md "Plugins", and the new AGENTS.md for other agents):
  every plugin we write lives in its own repo under Theyashsawarkar and
  is pulled in, never copied in, so each one can be tested and upgraded
  on its own and installed without the rest of vayu.
- A plugin added to tmux.conf after a machine was set up is now cloned on
  the next tmux load (`plugins-missing.sh`, a quick directory check; TPM's
  installer runs only when one is missing), so a `git pull` of vayu is
  enough. `install.sh` already cloned every `@plugin` line on fresh
  installs. Tested: with tmux-gh-pr removed, a reload cloned it and bound
  prefix G.
- keybind-search.py also reads `# keybind:` lines from tmux plugins'
  `scripts/` dirs, so the PR popup's keys stay in both searches.

## 2026-10-16 (PR popup: sections across repos, like gh-dash)

- The PR popup (prefix G) only listed the PRs of the repo it was opened
  in, so it was useless anywhere else. It now has sections, like
  gh-dash: each is a GitHub search across all repos, run as one of the
  gh accounts, so work (nimapdevyash) and personal (theyashsawarkar) PRs
  sit side by side and work from any folder.
- Sections come from `~/.config/gh-pr/sections` (`name | account |
  search`), local and not in this repo; the popup writes generic
  defaults (review requested, my PRs, involved) on first run, and E
  opens the file. Opened inside a GitHub repo, a "<repo> (here)" tab is
  added unless a section already pins that repo.
- h/l switch sections (tabs with counts, in a "sections" box above the
  list); f cycles open / merged / closed / all for every section. Each
  section is one GraphQL search with CI and review state included; all
  sections are fetched in the background at start, so switching is
  instant from cache.
- Rows carry owner/repo#number, so every view and action knows its repo;
  checkout (o) only runs inside a clone of the PR's repo.
- Layout L2, picked from mockups: a box of section tabs across the whole
  popup (the current one a rounded gold capsule, like the active window
  in the tmux bar; the account and any search on the right), then the PR
  list and the preview (42%). fzf can't draw anything spanning its list
  and preview, so the popup runs its own small tmux session, gh-prs-<pid>:
  the strip is a 3-line pane redrawn when the section/state/account/
  search or a count changes, fzf is the pane below. Each PR is one line in
  aligned columns (CI, review, repo, #, title, author, age, +/-) under
  headings inside the list box; merged/closed tags only show in the
  "all" view.
- Nothing in the popup moves around: the repo column used to hide in
  one-repo sections, which shifted the headings and rows whenever the
  section or data changed, so every section now has the same columns
  (checked: the heading row is byte-identical across sections, states
  and accounts). Tab counts take a fixed 2 cells (· while loading), so
  tabs don't shift as counts arrive, and "? keys" moved from the list's
  title (where it moved with the section name) to the strip's right end.
- prefix G inside the popup now closes it natively (it kills that
  session); the Ctrl+a-then-G workaround is gone.
- No key legend on screen: ? opens a real popup over everything with every
  key (move / read / act); any key closes it.
- u switches account: all sections, then only one gh account's (its
  sections, plus the account-less ones run as it), shown on the strip.
- s searches GitHub within the current section: anything GitHub search
  takes (author:x, label:y, head:branch, words), shown on the strip;
  empty clears. F toggles open ↔ all; open stays the default.
- The list is just #, title, author, age and +/-: the repo name and the
  CI / review icons moved to the preview, whose overview is now in
  blocks: repo + #, the full title (wrapped by words), state badge,
  author, times and branch; then status (merge, checks, reviews,
  changes, labels, assignees, each with an icon in one column), files
  (long paths shortened in the middle instead of wrapping with ↳),
  description (wrapped by words, not mid-word) and activity. Diff and
  comments wrap themselves, so fzf's ↳ markers are gone.
- S manages the sections from the popup: add (name, account picked from
  the signed-in ones, GitHub search), edit, delete (asks first), move
  left/right, and pin the repo you're in. It rewrites
  ~/.config/gh-pr/sections, keeping its comment header (tested: add,
  delete and move round-trip back to an identical file).
- Headings and rows share one indent, so "#", title and author line up
  exactly over their columns.
- m opens a merge panel instead of a one-line prompt: readiness
  (checks, review, conflicts, up to date with the base, draft), the
  commits that land, and only what fits the PR's state: the repo's
  allowed merge methods when it's ready (squash with an editable commit
  title, prefilled "title (#n)"), update branch when it's behind,
  auto-merge or an admin merge when it's blocked, check out to resolve
  when it conflicts (or the gh command, outside its clone), mark ready
  when it's a draft. It re-reads the PR after each step and confirms
  once before merging; a spinner runs while GitHub works.
- Tested on Theyashsawarkar/pr-playground, a public test repo with one PR
  per situation (clean, conflicting, behind a branch that requires
  up-to-date, failing CI, draft, and one needing an approving review;
  nimapdevyash is a collaborator so it can approve). A squash merge
  through the panel landed as "Add a farewell helper (#1)" and deleted
  its branch.
- The preview's label is " repo · 1 overview …": no PR number (it's in
  the list and the overview) and a space before the repo name.
- The tab strip flickered: every background fetch (on open, f, u, h/l)
  cleared it and redrew it, and building the frame takes ~100 ms of jq.
  It now builds the frame first, writes it over the old one in one go,
  and skips the write when nothing changed (checked: 22 identical frames
  in a row during f, one change when the counts arrive).
- The account picked with u is remembered in ~/.cache/gh-pr/last-account,
  so it survives closing the popup and rebooting (if still signed in).
- Every tool popup now has the rounded rose border with its name top
  left, like lazygit: sessions (prefix s), pull requests (prefix G) and
  keys (prefix ?) were borderless. Their own inner "sessions" / "tmux
  keys" frame and label went, so the name shows once.
- Fixed: from the real tmux server the popup found no `gh` (Homebrew's,
  added to PATH by zshrc, which the systemd-started server never runs),
  so it only worked when tmux was started from a shell. The script now
  adds Homebrew's bin when gh isn't on PATH. Also, a failed token lookup
  no longer leaves the preview empty: it falls back to gh's active
  account; and fzf's {1} (which keeps the trailing tab) is trimmed.
- Tested from a folder outside any repo, from cli/cli (the "here" tab and
  checkout prompt) and from vayu (no duplicate tab), and in a kitty
  window whose tmux has the same PATH as the real server (screenshot).

## 2026-10-16 (tmux: visible copy-mode selection, mouse copy)

- Copy-mode selections had no highlight at all: since tmux 3.6,
  copy-mode-selection-style and copy-mode-position-style default to
  "#{E:mode-style}", which renders unstyled. Both are now set to the rose
  mode style, so prefix Enter, then v, shows what's selected (checked with
  a screenshot in kitty). Taken from nimapdevyash/dotfiles, which had the
  fix.
- Mouse, also from that config: a drag copies to the clipboard and keeps
  the highlight (a click clears it); double-click copies a word and
  triple-click a line, in or out of copy mode (apps that use the mouse
  themselves still get the clicks).

## 2026-10-16 (tmux: a pull request popup, prefix G)

- New `gh-pr.sh`, opened with prefix G (next to lazygit's prefix g), for
  the repo in the current pane. Everything a PR review needs, without
  the browser: a list with CI (✓ ✗ ●) and review state (✔ approved, ✎
  changes requested, ○ waiting) per PR, and four views: overview (state
  badge, merge readiness, checks, reviewers, per-file change bars,
  description), diff, checks (Enter shows the failed jobs' logs) and
  comments (conversation plus comments on the code).
- Actions: merge (squash / merge commit / rebase / auto-merge, deletes
  the branch on GitHub only, never touches the local checkout), approve,
  request changes and comment (in $EDITOR), close/reopen, checkout,
  draft/ready, copy link, browser. Filters: open, review requested,
  mine, closed, merged, all.
- Vim-style: opens in normal mode (letters are commands); / searches,
  Enter or Esc goes back. Every key is in the popup's footer and in the
  keybinding search ("PR popup").
- Opens instantly: the last list is cached per repo and refreshed in the
  background ("refreshing…" in the label); details for the first 15 PRs
  are fetched ahead, 4 at a time. GitHub calls take 1.5-4 s here.
- The account follows the folder: `git config github.user` (set in the
  personal/work git configs) picks the gh account's token, so vayu's PRs
  use theyashsawarkar and work repos nimapdevyash, with no `gh auth
  switch`.
- prefix G inside the PR popup closes it. tmux doesn't get keys while a
  popup is open, so the popup catches it itself: Ctrl+a marks the time
  and a G within 2 s quits (a plain G still jumps to the last PR).
- `less` added to pacman.txt: the full-screen views page through it
  (it wasn't installed; PAGER was `more`).
- Tested on cli/cli (read-only): list, all four views, search mode,
  filters, full screen, failed-job logs, and the merge/close prompts up to
  cancel. Actions that write to GitHub (merge, approve, comment, close)
  are not yet tested against a real PR.

## 2026-10-16 (waybar: a visible thin border on every capsule, lit on hover)

- Every capsule has a 1px Mauve border at 60% (was 18%, nearly invisible
  on a light or blue wallpaper). "Off" states (docker idle, bluetooth
  off, phone disconnected, network disabled) used to drop the border to
  transparent; they keep a dim gray one now, so each capsule is always
  outlined.
- Hovering any capsule, the workspaces group included, turns its border
  solid Mauve with a soft glow (power stays red). The hover rule moved to
  the end of style.css: it sat before the state rules (#network.wifi,
  #battery.warning...), which have the same specificity, so hovering a
  capsule in one of those states never changed anything.
- Checked from zoomed screenshots at rest and while hovering brightness
  and the ethernet capsule.

## v1.19.0-nightly -- 2026-10-16

## 2026-10-16 (tmux: vim-style pane keys, no underline on the active window)

- prefix h/j/k/l moves focus between panes like vim (replacing tmux's
  prefix l = last window). prefix n/p switch to the next/previous window
  and wrap around from the last window to the first.
- prefix Shift+h/j/k/l resizes the pane (5 columns / 2 rows, same as
  Alt+Shift+arrows) and repeats: prefix H H H. Kill session moved from
  prefix K to prefix X, and last session from prefix L to prefix b.
- prefix \ splits side by side, replacing prefix |, so it's one key
  without Shift.
- Every tmux popup (session picker, lazygit, scratch shell, btop, key
  search, extrakto) is now the same size, 90% x 88%. They were four
  different sizes, down to 70% x 50%. The size is set once in tmux.conf
  (@popup_width/@popup_height) and popup.sh reads it; the one-line
  command prompt stays one line.
- Session picker (prefix s), left side redesigned: the search, the list
  and a key legend each get their own box. Each session takes two
  lines: name (gold dot = current) plus its window count, window names
  and directory. The legend names every key (enter switch, ctrl-x kill,
  ctrl-n new, esc close). New: Ctrl+n creates a session from the typed
  name even when it partly matches an existing one (before, Enter
  switched to the match). Ctrl+x on the current session now says why
  nothing happened instead of silently doing nothing. Search matches
  session names only, not window names.
- The active window capsule in the status bar had a line under it:
  tmux's window-status-current-style was "underscore". tmux.conf now sets
  it to default.

## 2026-10-16 (Alt+Space full screenshot, Alt+Shift+Space full recording)

- Alt+Space takes a full-screen screenshot (saved to
  ~/Pictures/Screenshots and copied to the clipboard). Alt+Shift+Space
  starts a full-screen recording and stops it on the next press (saved to
  ~/Videos/recordings). A 60% keyboard has no Print key; Print, Super+Print
  and Super+R still work on a full-size keyboard.

## 2026-10-16 (second laptop: install failures fixed, hardware detected instead of hardcoded)

- Installed on an HP ProBook 640 G3 (Intel i5-7200U, HD 620, Intel 8265
  Wi-Fi), the first machine other than the Acer A315-23. The install log
  ended with two failed steps and vayu-verify at 90/92; a hardware audit
  found more that failed silently. All fixed, and everything that was
  tied to the Acer is now detected on the machine.
- mpd failed at install ("Failed to access ~/Music: No such file or
  directory"): a fresh machine has none of the directories mpd.conf names.
  New `mpd.service.d/prepare-dirs.conf` runs `mpd-prepare-dirs.sh`, which
  reads them from mpd.conf and creates them.
- ydotool failed ("failed to open uinput device: Permission denied"): the
  `input` group applies at the next login and ydotool's udev rule at the
  next boot. `setup_groups` now grants the user an ACL on /dev/uinput so it
  works in the same boot.
- Neovim: `+qa` quit while mason.nvim was still installing, aborting 5
  tools and making nvim-treesitter fail with "Package is already
  installing". install.sh now starts nvim a second time and waits until no
  Mason package is installing.
- Lid-closed poweroff never fired on the HP: the hook read
  `/proc/acpi/button/lid/LID0/state` and the HP's lid is `LID`. It now
  takes whichever lid device exists (the DRY_RUN notification also finds
  the seat0 user instead of `yash`/uid 1000).
- battery-warning-dismiss never dismissed: it matched the adapter name
  `ACAD` (`AC` on the HP). It now finds the adapter by `type=Mains`.
- New `packages/hardware.sh`: microcode and GPU packages come from the CPU
  vendor and PCI display controllers (intel-ucode / amd-ucode,
  vulkan-intel + intel-media-driver / vulkan-radeon / vulkan-nouveau)
  instead of pacman.txt's `amd-ucode` and `vulkan-radeon`. The HP had no
  Vulkan or hardware video decode before this.
- `system/apply.sh` dropped the stock `kms` hook on every machine, but
  only Raven APUs get vayu-kms in its place; on the HP i915 loaded late.
  It now removes `kms` only where vayu-kms applies and puts it back
  elsewhere (shared `hw_is_raven`, also used by splash/apply.sh).
- Added `inetutils` (tmux-resurrect calls `hostname`: "hostname: command
  not found" on every autosave) and `rtkit` (PipeWire's "RTKit error:
  ServiceUnknown") to pacman.txt. The installer also `reset-failed`s the
  masked NvPCR units so `systemctl --failed` is clean after install.
- No more `/home/yash` or uid 1000: waybar, sway (`output * bg ~/...`),
  swaylock, tmux-main.service (`%h`), .zshrc and music-search.py use the
  home directory. rmpc gets MPD's socket from `MPD_HOST` (new
  `zsh/.profile`, sourced by greetd, with fallbacks in rmpc-toggle.sh and
  music-search.py), since config.ron can't expand variables. nwg-bar
  can't expand `~` or `$HOME` in icon paths (tested: broken icons), so
  the new `nwg-bar-launch` writes the template with the home directory
  filled in under $XDG_RUNTIME_DIR. The rmpc/mpv popups are sized in
  `ppt` instead of pixels for 1920x1080, and the greeter title is the
  hostname instead of "Ace".
- docs/docker-user-rules.service ran `/home/yash/dotfiles/...`; it now
  has an `@DOTFILES@` placeholder that DOCKER_SECURITY.md's install
  command fills in with the checkout's path. The greeter README showed
  the old fixed "Ace" title; it's the hostname.
- Verified on the HP: mpd and ydotoold active, no failed system or user
  units, vulkaninfo shows the HD 620 on ANV, iHD VA-API present, `kms`
  in HOOKS, lid and AC detection read `LID` and `AC`, rmpc connects
  through MPD_HOST, the rmpc popup opens at 1142x613, keybinding check
  OK, `vayu-verify` 92 passed / 0 failed, system/ and splash/ match the
  repo.

## v1.18.0 -- 2026-10-04

## 2026-10-04 (pre-release check for v1.18.0 Stable)

- Everything since v1.17.0 was tested live: vayu-elevate on this laptop
  with real approvals (approve, decline, deny with Esc, auto-close after a
  run, failure staying open; its own updates installed through it), the
  site on GitHub Pages, and a full fresh-container install of the Nightly
  channel (entry below) with 37/37 checks on the result.
- This machine before tagging: `vayu-verify` 92 passed / 0 failed (after
  marking gtk4, libadwaita and adwaita-icon-theme explicitly installed,
  via vayu-elevate, since they're now listed in `packages/pacman.txt`);
  `ai/`, `splash/` and `system/apply.sh --check` all match the repo;
  keybinding check OK; no failed system or user units.

## 2026-10-04 (fresh install verified: AI tools, shutdown fixes, docs)

- Ran the one-line Nightly install in a clean `archlinux:latest`
  container as a sudo user (`su -l`, installer pinned to the pushed
  commit; 47 min, 1495 s of it AUR builds). Every step passed except the
  three that need a running systemd (services, user services, dconf;
  they passed on the laptop) and the boot splash, fixed in the entry
  above and then re-run there cleanly (`splash/apply.sh --check`: matches
  the repo; only warning: no `/etc/kernel/cmdline`, the container has no
  UKI). Two installer bugs found and fixed on the way: `$USER` unset under
  `set -u`, and the splash daemon-reload.
- 37 checks on the result, all passing: vayu-elevate installed root-owned
  (CLI, window, runner, config/data dirs, `ai/apply.sh --check` clean);
  its packages present (gtk4, libadwaita, adwaita-icon-theme,
  python-gobject, libnotify); GTK4 + libadwaita load; schema, bad-request
  rejection (exit 2), MCP handshake, and a clean error with no desktop;
  the install dir isn't writable by the user. Stowed wiring: the global
  `~/.claude/CLAUDE.md` note, the sway float rule, keybinding search
  listing the window's keys and the SysRq keys, the vayu-verify section,
  the update notice, `ai/` not stowed. System: `kernel.sysrq = 176`,
  `RebootWatchdogSec=0`, the shutdown blanking hook and the hold unit.
  Docs and screenshots in the checkout.

## 2026-10-04 (splash/apply.sh: a failed daemon-reload no longer skips the rest)

- In the fresh-container install, `splash/apply.sh` stopped at
  `systemctl daemon-reload` (no running systemd), so the shutdown blanking
  hook, the initramfs hook order and the kernel options were never
  installed. Like `system/apply.sh` and `greeter/apply.sh`, the live reload
  now only warns: the files are what count, and they apply at the next
  boot. A real install always has systemd, but a chroot install (from the
  Arch ISO) doesn't either.

## 2026-10-04 (install.sh: don't depend on $USER being set)

- A fresh-container run of the one-line Nightly install stopped in
  preflight: `USER: unbound variable`. Login sets USER, but `docker exec`,
  `su -c` and `systemd-run` don't, and install.sh runs with `set -u`. It
  now falls back to `id -un` and exports it for the apply scripts.

## 2026-10-04 (fresh installs get the AI tools' packages explicitly)

- `packages/pacman.txt`: `gtk4`, `libadwaita`, `adwaita-icon-theme`.
  vayu-elevate's window needs them; until now they only arrived as
  dependencies of zenity and pavucontrol (and `ai/apply.sh` would have
  installed them), which breaks silently if those ever leave the list.

## 2026-10-04 (site: one width everywhere, more room for content)

- The site used four widths: navbar 1180px, hero 1280px, homepage
  sections 1180px, docs layout 1280px, with the docs article ~900px on a
  1920px screen (so wide tables wrapped). Now one `--site-width` (1480px,
  `assets/style.css`) sets them all, each container adding its own padding
  on top so the visible edges match: navbar pill, hero card, feature and
  docs grids, docs sidebar and article all span 203-1683px at 1900px wide.
- The docs article is now ~1190px; prose lines are capped at 100ch (was
  78ch) so text stays readable.
- Fixed along the way: the docs content area is a `<main>`, so the
  homepage's `main { padding: 0 2.5rem }` also applied there and pushed the
  article 40px in from the navbar's edge.
- Measured in Chrome on a local build (element edges via
  getBoundingClientRect); neither Troubleshooting table scrolls any more.

## 2026-10-04 (site: real tables, clickable tool rows, a structured Tools page)

- Tables on every docs page were bare columns (no table styling existed).
  Now a framed grid in the Mocha palette: header row, row dividers,
  rounded border, label-style first column on two-column tables, long
  inline commands wrap inside their cell, and a too-wide table scrolls by
  itself on a phone instead of the page.
- Table rows with exactly one link to a section on the same page become
  clickable as a whole (`assets/docs.js`): click, or Tab to the row and
  Enter, and the page smooth-scrolls to the section and the heading glows
  briefly; an arrow shows on hover. Selecting text in a row doesn't
  navigate. Rows without such a link (Troubleshooting's) are unchanged.
- The sidebar lists subsections (h3) nested under their section on short
  pages (8 sections or fewer: Tools, Keybindings); Architecture and the
  Changelog stay sections-only.
- Tools page restructured: the overview table, then one section per tool
  (`vayu-elevate`) with a lead, an "At a glance" table (command, MCP,
  runs as, expiry, logs, install paths, source) and subsections: What you
  see, Keys, What's recorded, For agents (sending a request, reading the
  result, over MCP), Letting agents know, Security. Status, state and exit
  codes are tables instead of run-on sentences.
- Checked in Chrome on a local build: clicking the row's text lands the
  heading under the navbar with the glow and the sidebar entry active;
  Enter on the focused row navigates; Troubleshooting's tables wrap.

## v1.18.0-nightly -- 2026-10-04

## 2026-10-04 (site: a Tools section, with vayu-elevate screenshots)

- The navbar's "AI tools" is now **Tools** (every page), leading to the
  Tools page (`docs/AI-TOOLS.md`, same URL): the tools the desktop
  provides, starting with an **AI tools** overview table, then
  vayu-elevate in full. The homepage card says Tools too.
- Two screenshots of the approval window over the desktop, cropped to the
  window so it reads at column width: a three-command request with the
  password typed (`assets/elevate.jpg`), and the same window after the run
  (`assets/elevate-done.jpg`; captioned as example output, since the run
  shown used a stand-in runner, not a real pacman). Captured from the repo
  copy of `dialog.py` (identical to the installed one) on a scratch
  workspace with notifications in DND.
- Docs pages style images: fit the column, rounded, framed like the
  homepage slides (`assets/docs.css`).

## 2026-10-04 (vayu-elevate: the window closes after a run)

- After approving, the window stayed open and neither Enter nor Esc
  closed it. Two causes: by design it stayed open to show results, and
  disabling the password field while it had focus left GTK's focus broken
  ("GtkText - did not receive a focus-out event"), so the keys never
  reached the window's handler.
- Now: after a fully successful run it shows the ticks and closes itself
  after 1.5 s; after a failure it stays open with the error, and Enter,
  Esc or Close closes it. The key handler runs in the capture phase (sees
  keys before any widget), and focus leaves the password field before it
  is disabled.
- Tested with a fake sudo/runner (success closes itself; failure stays,
  then Enter and Esc each close it) and live: `id -un` returned `root`
  and the window closed on its own. The fix itself was installed through
  vayu-elevate (one `install -o root` command, approved in the window).

## 2026-10-04 (vayu-elevate: AI agents ask for root, you approve once)

- New `ai/` (not stowed; `ai/apply.sh` installs it root-owned, wired into
  `install.sh`, `vayu-verify` and the update notices): tools the desktop
  gives AI agents. The first is `vayu-elevate`. Instead of an agent asking
  you to paste sudo commands, it sends them (JSON: `requester`, `reason`,
  `commands: [{cmd, why}]`) and blocks. A GTK4/libadwaita window in
  Catppuccin Mocha (floating, glass, `sticky`) shows each command under
  its reason with a checkbox; you untick what you don't want, type your
  password once and press Run. The ticked ones run as root (`bash -c`,
  from `/`, no stdin, 30 min each), stopping at the first failure; the
  agent gets JSON back with each command's decision, state, exit code and
  output. Exit codes 0/1/3/4/2 (all ok / one failed / nothing ran / some
  declined / error). Expires after 10 min; 3 wrong passwords or Esc deny.
- `vayu-elevate --mcp` serves the same as an MCP tool
  (`request_root_commands`) for agents without a shell. Claude Code is
  told about the tool in the global `~/.claude/CLAUDE.md`.
- Hardening: the window and runner are root-owned; the window starts as a
  transient user service with `env -i` (not a child of the agent),
  non-dumpable, Python `-I`, root-owned XDG dirs so user GTK CSS can't
  hide a row; requests with control or invisible characters (bidi
  overrides, zero-width) are refused; the password goes to `sudo -S -k`
  through a pipe, never to disk, and `-k` leaves no cached credentials.
  Every command run as root is logged to `/var/log/vayu-elevate.log`;
  every request to `~/.local/state/vayu-elevate/requests.jsonl`. Threat
  model (a consent gate, not a sandbox against malicious same-user code):
  `ai/README.md`.
- Docs: new **AI tools** page (`docs/AI-TOOLS.md`: user guide, agent
  protocol, MCP setup, security), three Troubleshooting entries, README.
  The window's keys (Esc, Enter, Space) are in the keybinding search
  (source "Vayu", scanned from `/usr/local/lib/vayu-elevate`).
- Verified live: a three-command request with the third unticked returned
  exit 4; `id` ran as uid 0, `ls -ld /root` read the root-only directory,
  the declined `echo` didn't run; `sudo -n` still asks for a password
  afterwards; the request directory was cleaned up. Denial with Esc, bad
  requests (no `why`, a U+202E override, bad JSON) and the MCP handshake
  were tested too.

## 2026-10-04 (site and README: new screenshots)

- Replaced the landing page's five screenshots (from early September,
  before the login, splash and logo work) and added a sixth, the boot
  splash. Captured with `grim` at 1920x1080 on a scratch workspace with
  notifications in DND, scaled to 1600x900 with `vips` (Q86, metadata
  stripped; 1.5 MB for all six): the tiled desktop (Neovim on
  `splash/make-frames.py`, rmpc on a paused track with its art, btop's
  CPU/memory/disk panels), the launcher, keybinding search ("window"),
  emoji picker ("wind") and power menu. The splash slide is
  `splash/theme/logo.png` centred on black, i.e. the frame Plymouth holds.
- Kept out of the shots: browser and tmux contents, notifications, and
  btop's network panel (it shows the LAN IP). rmpc played silently with
  MPD's output disabled, then was stopped and the output re-enabled.
- Gotcha for next time: `swaymsg kill` on a kitty running a program
  opens kitty's "close this window?" prompt instead of closing it; close
  scratch windows by killing their PIDs from `swaymsg -t get_tree`.
- The carousel styles a sixth offset; README's placeholder Screenshots
  section now shows the images with their keys.

## 2026-10-04 (site: the logo in the navbar)

- The navbar brand on every page (homepage and the docs layout) is the
  splash logo, still and 1.9rem tall, instead of the serif "Vayu" text,
  so the name appears in one style across the site. Thicker strokes than
  `splash/logo.svg` so the hairlines hold up at that size; the link is
  labelled "Vayu home" for screen readers. Checked on a local build
  (homepage and Troubleshooting page).
- First push showed an empty brand in a browser that still had the
  previous `style.css` cached (Pages sends `max-age=600`): the SVG had no
  size without the new rule and collapsed to 0x0. It now carries
  `width="76" height="30"` itself; checked live with the stale stylesheet
  still loaded (76x30, logo visible).

## 2026-10-04 (site: the splash logo and a shlok in the hero)

- The homepage hero shows the boot splash logo instead of the plain
  "Vayu" heading, animated in CSS with the same timings and easings as
  `splash/make-frames.py`: the letters write themselves, the wind line
  sweeps out and curls, then a light runs along it every 2.4 s. The Y is
  two paths (arms, then stem), as in the Plymouth frames. Reduced-motion
  visitors get the finished logo; screen readers still read "Vayu".
- Under it, the opening salutation to Vayu from the Taittiriya Upanishad
  (1.1.1): नमस्ते वायो । त्वमेव प्रत्यक्षं ब्रह्मासि ॥ ("Salutations to you,
  Vayu. You alone are the visible Brahman."). Devanagari only; the
  translation and source are in its hover title. System Devanagari fonts,
  no web font.
- Checked in Chrome against a local Jekyll build: mid-draw, finished, and
  the light on the wind line.

## v1.17.0 -- 2026-10-04

## 2026-10-04 (pre-release check for v1.17.0 Stable)

- Settled the four "Pending" items since v1.14.0, on this machine after
  today's reboots: login goes through greetd (session `Service=greetd`)
  with the patched `/usr/local/bin/tuigreet-ace`; sddm is uninstalled and
  its unit gone; a cold boot shows no swayidle/swaylock-on-sleep failures
  in `journalctl --user -b`.
- Machine state: `vayu-verify` 91 passed / 0 failed; no failed system or
  user units; boot errors are only the known benign ones (TDX not
  supported, wpa_supplicant multicast notice, gkr-pam control file,
  kdeconnect duplicate D-Bus name).
- Not tested here: a fresh install of the splash on hardware other than
  this Raven APU laptop (no `vayu-kms` there; Plymouth uses simpledrm until
  the GPU driver loads). Covered in `docs/TROUBLESHOOTING.md`.

## v1.17.0-nightly -- 2026-10-04

## 2026-10-04 (the docs site builds from development)

- GitHub Pages now builds from `development` instead of `main`. Docs
  written during a nightly reached the site only at the next Stable
  release, and the Changelog page's Stable/Nightly toggle had nothing to
  hide on `main`. Install commands are unchanged. Why and what it means:
  `docs/ARCHITECTURE.md` ("A public docs site...") and
  `docs/VERSIONING.md`.

## 2026-10-04 (Troubleshooting page; SysRq as the way out of a hung shutdown)

- New `docs/TROUBLESHOOTING.md`, on the site as **Troubleshooting** (top
  nav on every page, a card on the homepage, linked from the README's
  install-failure notes and `splash/README.md`). One section per symptom,
  each with why it happens and commands to run as-is: a shutdown stuck on
  the logo, a black screen that doesn't power off, getting the 10-min
  watchdog reset back, which text after the logo means which part is
  missing, the ~15 s firmware logo, a boot stuck on the Vayu logo, text
  instead of the logo, login and sway failures, the still-open lock-screen
  black-out after a lid close, the 30-min lid power-off, install failures,
  and what to include in a bug report.
- New `system/etc/sysctl.d/99-sysrq.conf`: `kernel.sysrq = 176` (sync,
  remount read-only, reboot/power-off; systemd's default 16 allows only
  sync). It replaces the reset that `RebootWatchdogSec=0` (below) took away:
  if the last stage of a shutdown hangs, hold Alt+PrtSc and press S U B
  (or O) instead of holding the power button. Nothing that dumps memory or
  kills processes is enabled. What's still automatic without the watchdog:
  each service gets 90 s to stop, and the reboot/poweroff targets force the
  action after 30 min (`JobTimeoutAction=reboot-force`/`poweroff-force`).
  Only a hang in the kernel's final stage has no timer now.
- The SysRq combos are in the keybinding search: `keybind-search.py` also
  reads `# keybind:` lines from `/etc/sysctl.d` (new source "Kernel"), and
  `force` is now an allowed first verb. Row added to `CLAUDE.md`.
- Verified after `system/apply.sh`: `sysctl kernel.sysrq` = 176,
  `vayu-verify` 91 passed / 0 failed, and the keybinding search lists both
  Kernel combos. The keys themselves weren't pressed: B and O reboot or
  power off on the spot.

## 2026-10-04 (no watchdog line after the shutdown logo)

- Reboot still showed a line or two of text (with a kernel timestamp)
  between the Vayu logo and power-off, although the blanking hook was
  installed. Every recent shutdown's kernel log has one crit-level line,
  `watchdog: watchdog0: watchdog did not stop!`, printed when PID 1 closes
  the hardware watchdog it armed for shutdown (`RebootWatchdogSec`, default
  10 min) on handing over to `systemd-shutdown`. Crit passes `loglevel=3`,
  and it lands before the blanking hook runs.
- New `system/etc/systemd/system.conf.d/no-reboot-watchdog.conf`:
  `RebootWatchdogSec=0`, so the watchdog isn't armed for shutdown. A hung
  shutdown is no longer reset after 10 min (see the SysRq entry above, and
  "Shutdown: I want the automatic 10-minute reset back" in
  `docs/TROUBLESHOOTING.md` to undo it).
- Confirmed by a reboot: logo, then black, then the firmware logo, with no
  text in between.

## 2026-10-04 (where amdgpu's load time goes)

- Booted once with `initcall_debug` to find out why the Acer logo stays up
  ~16 s. amdgpu's own init (`amdgpu_init`, firmware included) takes 0.3 s;
  the 6.1 s before it is the kernel loading the module file (decompression
  is 0.08 s, the CPU was at full clock, warm and cold boots are the same).
  The earlier ~3 s estimate was low. Nothing to tune in the hook or
  driver options; building amdgpu into a custom kernel is the only fix,
  not worth maintaining for now. `splash/README.md` updated with the
  numbers; `initcall_debug` removed again.

## 2026-10-04 (no text after the shutdown logo)

- Reboot showed the logo, then a screen of white text, then black, then the
  Acer logo. The journal and Plymouth's log both end at the switch into the
  shutdown ramfs, so the likely cause came from systemd's source: right after
  that switch `systemd-shutdown` calls `make_console_stdio()`, which puts
  `/dev/console` back in text mode (`KDSETMODE KD_TEXT`) and only erases
  from the cursor line down. The console was redrawn over the logo with
  whatever was still on it.
- New `splash/vayu-splash-blank.shutdown`, installed by `splash/apply.sh`
  to `/usr/lib/systemd/system-shutdown/` (the only place
  `systemd-shutdown` runs hooks from, just before that switch): clears the
  console, hides the cursor and sets all 16 console colours to black, so
  anything drawn after the logo, including the kernel's "reboot:
  Restarting system", is black on black. Expected flow on reboot: logo,
  black, Acer, logo, login. Power-off: logo, off.
- Not fully explained: on SIGTERM Plymouth hands its DRM fd (still DRM
  master, frame still scanned out) to `plymouthd-fd-escrow`, which is in
  the shutdown ramfs at the path `plymouthd` execs, so the text console
  shouldn't reach the screen at all. Something releases it anyway. The
  blanking doesn't depend on what: black on black stays black. Confirmed
  by reboots: the screen of text is gone (the one line left was the
  watchdog, fixed in the entry above).

## v1.16.0-nightly -- 2026-10-04

## 2026-10-04 (splash on reboot/power-off, Mocha login border)

- Reboot and power-off now show the Vayu logo through to the end:
  `splash/vayu-splash-hold.service` (installed and enabled by
  `splash/apply.sh`) starts once Plymouth's shutdown splash is up and
  holds the final reboot/power-off until the intro has played (2.6 s),
  even when everything else has already stopped. Skipped if Plymouth isn't
  running.
- The text that flashed before the shutdown splash was tty1 showing
  through between sway exiting and Plymouth starting, with old boot
  messages still on it. `vt-palette.service` now clears tty1 and hides its
  cursor before greetd starts.
- Login box border was VGA red: `vt-palette.service` ran before
  `plymouth-quit`, and Plymouth restores the kernel's default palette as it
  quits. It now runs after `plymouth-quit`, so `border = "red"` is Mocha's
  red again.

## 2026-10-04 (faster, flicker-free boot: early amdgpu, splash ordering, sway log off tty1)

- Measured after the splash reboot: greeter at 14.3 s after kernel start.
  amdgpu loaded from the root filesystem at 14.3 s and stalled nearly all
  of userspace from 8.2 s (greeter PAM, Wi-Fi auth and power-profiles all
  resumed in the same 40 ms). Loading `i915` as a test takes ~1 s whether
  compressed or not, so amdgpu (3x the size) is ~3 s of in-kernel CPU
  however it's loaded; the fix is to pay it early and alone.
- New `vayu-kms` mkinitcpio hook (`splash/initcpio/`, installed by
  `splash/apply.sh` on Raven-family APUs only): loads `acpi_cpufreq`, then
  amdgpu, as the initramfs's first job, and packs only the `raven*` and
  `picasso*` firmware (~400 KB) instead of the `kms` hook's ~30 MB. Test
  image: 22 MB vs 16 MB today and 47 MB with `kms`.
- `plymouth` hook moved after `consolefont`: Plymouth puts the console in
  graphics mode, so setfont was skipped ("All allocated virtual consoles are
  busy"), and tuigreet drew first on the firmware framebuffer, then again
  at 240x67 after amdgpu, then again once the font landed: the login-screen
  flicker.
- The "0"s between login and desktop were sway's own log lines
  (`00:00:00.123 [INFO] ...`) on tty1: greetd gives the session the VT as
  stdout/stderr. The session command now starts with `systemd-cat -t sway`,
  so they go to the journal (`journalctl -t sway`).

## 2026-10-04 (boot splash: the Vayu logo, animated, instead of boot text)

- New `splash/` (not stowed): a Plymouth script theme that shows the Vayu
  logo between the firmware logo and the login screen. The logo
  (`splash/logo.svg`) is hairline spaced capitals -- the A has no
  crossbar, so air passes through it -- over a wind line that curls off at
  the end, in Mocha mauve to rosewater. Picked from several styles and
  motions previewed in the browser.
- Motion: the letters write themselves one after another, the wind line
  sweeps out and curls, then a soft light keeps running along the wind
  line until tuigreet starts. `splash/make-frames.py` renders it into 116
  transparent 25 fps PNGs (828 KB). It measures dash lengths itself rather
  than relying on SVG `pathLength`, and draws the Y's stem as its own
  stroke, since cairo restarts the dash at every moveto (that left a stray
  dot).
- `splash/apply.sh` installs `plymouth`, the theme and
  `/etc/plymouth/plymouthd.conf` (`ShowDelay=0`), puts the `plymouth` hook
  after `udev`, appends `quiet splash loglevel=3 rd.udev.log_level=3
  plymouth.use-simpledrm` to `/etc/kernel/cmdline`, then runs
  `mkinitcpio -P`. `plymouth.use-simpledrm` is needed because there's no
  `kms` hook: without it Plymouth waits for amdgpu, which loads from the
  root filesystem, so the first seconds would be blank.
- Wired in like `greeter/`: an `install.sh` step, a `vayu-verify` section
  (`apply.sh --check`), an update notice in `update-apply.sh`, excluded in
  `dotfiles-stow-packages`, `plymouth` added to `packages/pacman.txt`.
- Measured before this change: the 4.3 s that NetworkManager seemed to take
  is amdgpu loading. hostnamed (`PrivateNetwork=yes`) can't set up its
  namespace until the driver finishes, and NetworkManager waits on hostnamed.
  The time moved from "kernel" to "userspace" when the `kms` hook went; the
  total is the same. The splash now covers it.

## 2026-10-04 (boot: 5.8 s in the loader came from a 47 MB initramfs)

- `systemd-analyze` showed 5.8 s of "loader" with the menu timeout already
  0. The cause was the `kms` hook in `/etc/mkinitcpio.conf`: for amdgpu it
  packs the driver plus firmware for every AMD GPU generation, so the
  initramfs was ~47 MB unpacked, and this Insyde firmware reads the UKI off
  the ESP slowly.
- `system/apply.sh` now removes `kms` from `HOOKS` and `--splash` from the
  mkinitcpio presets, then runs `mkinitcpio -P`. amdgpu loads from the root
  filesystem instead, and systemd-vconsole-setup reapplies the console font
  (the greeter's `ter-v24n-ace`) when the new framebuffer console appears.
  `apply.sh --check` (and so `vayu-verify`) flags either if it comes back.

## 2026-10-04 (swappiness: a leftover sysctl file was overriding the repo)

- After the install, `vm.swappiness` was still 10. `/etc/sysctl.d/99-sysctl.conf`
  (hand-made in June, owned by no package, the real origin of the old
  value) sorts after `99-custom.conf`, so it won. `vayu-verify` passed
  anyway because it compared files, not the live values.
- Wi-Fi regulatory country: `wireless-regdb` alone left the kernel on the
  "world" domain (`iw reg get`: country 00, fewer 5 GHz channels, lower
  power). `system/apply.sh` now sets `WIRELESS_REGDOM="IN"` in
  `/etc/conf.d/wireless-regdom`, which its udev rule reads at boot.
- `system/apply.sh` has a `retired` list of leftovers that override the
  repo. Each is removed only while it holds exactly the known old content;
  otherwise it warns. `vayu-verify` now checks every value in
  `system/etc/sysctl.d/` against the live `sysctl`, so the next override
  like this shows up as a FAIL naming the key.

## 2026-10-04 (install.sh tested on a fresh Arch: remedies, diagnostics, fallbacks)

Ran the whole installer in a clean `archlinux:latest` container as a normal
sudo user: real pacman, real AUR builds, real `/etc`. The first run took 49
minutes. It turned up real bugs that this laptop's install never could,
because here everything was already in place:

- **swayfx can't be built from the AUR right now.** Its PKGBUILD depends on
  `scenefx0.5`, but scenefx 0.5 moved to [extra] as plain `scenefx`, with
  no `provides`. So a new machine had no compositor and no session to log
  into. New `packages/aur-patches/<pkg>.sed`: sed edits applied to a
  package's PKGBUILD before building. The swayfx one swaps the dependency,
  the fix from the AUR comments, and becomes a no-op once upstream fixes
  the PKGBUILD. The patched package is installed with `pacman --ask=4`, so
  it can replace a conflicting package.
- **Fallback if there's still no `sway`** after the AUR step: stock `sway`
  from [extra] (same config; swayfx-only lines just get flagged). The next
  run swaps swayfx back in.
- **The first wallpaper always "failed"** on a new machine. The image was
  saved, but `fetch_wallpaper.sh` exited 1 because the last command,
  `notify-send` with no desktop session, failed. It now ends with
  `exit 0`, and the installer judges the step by whether `current.jpg`
  exists.
- **Login shell set to `/usr/sbin/zsh`**, from `command -v` with
  `/usr/sbin` ahead of `/usr/bin` in PATH. That path isn't in
  `/etc/shells`, so pam_shells-style checks refuse it. The installer now
  uses the path `/etc/shells` lists.
- **The installer wrote app data into its own repo.** On a fresh home,
  stow "folds": a directory that doesn't exist yet becomes one link into
  the repo. So `~/.local/share` (and with it nvim's plugins),
  `~/.config/systemd` (`systemctl --user enable`'s `.wants` links),
  `~/.claude`, `~/.tmux` (TPM plugins) and the GTK dirs all pointed into
  `~/dotfiles`. The test run moved 52 files of nvim data back out of
  `kdeconnect/.local/share`. Worse, the dirty tree made every later run
  skip `git pull`, so the machine silently stopped updating. Now:
  - `STOW_REAL_DIRS` (manifest.sh), copied from this machine's layout,
    is created before stowing.
  - A folded link from an earlier run is replaced, and any app data
    that got into the repo is moved back to `~`.
  - `vayu-verify` checks each one.
- **Pulls with local changes.** nvim rewrites `lazy-lock.json` on every
  plugin update, so the tree is rarely clean. `git pull --ff-only` itself
  refuses when a change would be overwritten, and only then is the pull
  skipped, with a warning.
- **A pulled install.sh is re-executed.** bash keeps reading the file it
  started with, so a run that pulled a newer installer carried on with
  the old code.
- **The summary could die halfway.** It ran with errexit still on, so the
  first failing diagnostic ended the run before the footer and log path
  printed, which is exactly when you need them.
- **`system/` now goes before the AUR builds**, so they get
  `-j$(nproc)` and `!debug` from the start. Live reloads in
  `system/apply.sh` and `greeter/apply.sh` (`sysctl --system`,
  `daemon-reload`...) warn instead of failing the step, since the files
  are what count and they apply at the next boot anyway.
- **greeter/apply.sh** installs `tuigreet-launch` and the greetd config
  before the ~3 min tuigreet-ace build. If the build fails, the next boot
  still gets a login screen, with stock tuigreet.

Failure reporting, for a run that goes wrong on real hardware:
- Each failed step gets a `fix:` line in the summary, from `remedy()`:
  mirrors/keyring/clock for prerequisites, `yay -S <pkg>` plus the AUR
  page for a broken build, and so on.
- A failed run appends a diagnostics section to the log: clock, disk,
  memory, network/DNS, the pacman lock, the end of pacman.log, this
  boot's journal errors, and failed units.
- Preflight now stops early, with the exact fix, when the user can't
  sudo (wheel and visudo steps) or there's under 8G free. It turns on NTP
  if the clock isn't synced. If yay won't build from source, the
  prebuilt `yay-bin` is used.
- When a step function returns its own failure, the message is now "the
  x lines above say what failed", not a misleading `line N: return`.
- README: what to have ready before running, and how to recover from a
  failure.

The container can't run systemd, so the services, user services, ufw and
dconf steps can't pass there. All of them ran for real on this laptop
earlier today.

## 2026-10-04 (system audit: swap tuning, package hygiene, caches, greeter PAM)

A full pass over the running system after the first real `install.sh`
run. Idle CPU, waybar (already signal-driven), power settings and the
portals were fine and left alone.

- **Swap tuned for zram.** `vm.swappiness=10` is a disk-swap value. With
  zram as the main swap it kept zram nearly unused, so memory pressure
  dropped page cache instead. Now `swappiness=180`, `page-cluster=0` and
  the watermark tweaks, per the ArchWiki zram page. zram moves from lz4
  to zstd (better ratio), and its size from the default min(ram/2, 4G)
  to min(ram, 8G). `/swapfile` stays as overflow. The zram change takes
  effect at the next boot.
- **makepkg** (`system/etc/makepkg.conf.d/vayu.conf`): builds use
  `-j$(nproc)` instead of one core, and `!debug` stops the `-debug` split
  packages. Three were installed for nothing: swayfx-, bruno-bin- and
  mongosh-bin-debug.
- **Journal** capped at 300M (`journald.conf.d/size.conf`); it had grown
  to 635M. `apply.sh` restarts journald when that file changes.
- **Greeter PAM** (`pam.d/greetd-greeter`): greetd uses this for the
  tuigreet session when it exists. It's the same as `pam.d/greetd`
  without `pam_gnome_keyring`, which had started a keyring daemon for the
  `greeter` user with `HOME=/` on every boot.
- **Packages:**
  - Added `pacman-contrib`, for `paccache.timer`: weekly, it keeps 3
    versions in the pacman cache, which held 2636 packages (7.4G).
  - Added `wireless-regdb`. Without it the kernel logged "regulatory.db
    failed" and wifi stayed on the restrictive world domain.
  - `systemd-boot-update.service` is enabled. The ESP still had
    systemd-boot 260 under systemd 262.
- **Listed packages marked explicit.** `--needed` skipped 13 listed
  packages already present as dependencies (mpv, curl, jq, python...), so
  they stayed "dependency" installs, and an orphan cleanup would have
  removed them. `install.sh` now runs `pacman -D --asexplicit` on those,
  and `vayu-verify` flags any that are left.
- **yay**: `install.sh` sets `cleanAfter`. `~/.cache/yay` held every
  version ever built (14G, cleared).
- **zsh**: `ZSH_DISABLE_COMPFIX=true` skips compaudit (~10-25 ms per
  shell).

## 2026-10-04 (tmux.service -> tmux-main.service: the link that kept vanishing)

- **Why `~/.config/systemd/user/tmux.service` kept disappearing** (it's
  in this changelog five times as "never linked"/"missing"): with
  `@continuum-boot 'off'`, tmux-continuum runs
  `systemctl --user disable tmux.service` every time a tmux server starts.
  For a unit file that is itself a symlink to outside the unit path (a
  stow link), `disable` deletes the symlink. So every login undid every
  restow. Caught by the first real `install.sh` run: `vayu-verify` passed
  at the end of the install, then failed after the reboot. The journal
  showed a `systemctl` reload from the first kitty/tmux window at the
  exact second the directory changed. Reproduced by hand.
- The unit is now `tmux-main.service`, a name continuum doesn't manage.
  Its `disable` call now just reports "Unit tmux.service does not exist".
  Checked on an isolated tmux server: nothing shows in tmux, and the link
  stays. Still not enabled; nothing referenced the old name.
- After the rename, `vayu-verify` passes all 68 checks on this machine.

## 2026-10-04 (install.sh: full log, per-step failure handling, reproducible)

- **Log file.** Every run writes
  `~/.local/state/vayu/install-logs/install-<date>.log` (`latest.log`
  links the newest). It holds the whole output, without colour codes or
  progress-bar redraws, plus a `set -x` trace with file:line for every
  command. The ERR trap prints the failing command, line and exit code.
  It starts with system info (kernel, CPU, RAM, free space, args), and
  each step is timed.
- **Failures.** Each step runs in a subshell with `errexit`, so the
  first failing command ends that step only. Only preflight,
  prerequisites, repo, yay and stow stop the run. The rest record the
  failure and carry on. Package names are checked first (`pacman -Si`,
  one AUR RPC call), and a failed batch is retried one package at a
  time, so one renamed package gets named instead of failing all 114.
  The summary lists every step, every failed item and the log path, and
  the exit code reflects it. Previously one bad package name aborted the
  whole install under `set -e`.
- **Bugs fixed on the way:**
  - The stow backup parsed stow 2.4's "existing target is not owned by
    stow: X" as the file `is`, and skipped symlinks entirely. Any
    foreign symlink in the way (checked in a sandbox) aborted the whole
    install. Both message forms now move the file aside, into a
    per-run `~/.dotfiles-backup/<date>/`.
  - `pacman -Sy git stow base-devel` was a partial upgrade. Now it's the
    keyring first (old install images), then a full `-Su`.
  - `sh -c "$(curl ...)"` for oh-my-zsh and Homebrew ran an empty script
    and "succeeded" if the download failed. Both now download to a file
    first.
  - `brew install pnpm` would have shadowed `/usr/bin/pnpm`, which here
    is corepack's shim. Now it runs `corepack enable`, and brew installs
    only `gh`, as on this machine.
  - The tmux plugins needed a manual `prefix + I`. Now they're cloned
    from tmux.conf's `@plugin` lines, not via TPM's `install_plugins`,
    which asks a tmux server for its path and can get `/` when none is
    running. Neovim plugins are restored headless from `lazy-lock.json`.
  - No first wallpaper (the timer's first run is at midnight; sway and
    swaylock need `current.jpg`).
- **Hand-over.** The copy `curl` fetches is always main's. After
  cloning, it re-runs the checked-out `install.sh`, so Nightly installs
  run Nightly's installer. The log, step results and timing carry
  across. A `sudo -v` keepalive stops long AUR builds stalling on a
  password prompt. Stale pacman locks are cleared, and the channel
  argument is checked before anything runs.
- Also runs `system/apply.sh` (previous entries) and the manifest's
  units, groups and firewall. Ends with `vayu-verify`.
  `update-apply.sh` now notifies you to run `install.sh` when an update
  touches `packages/` or `system/`.
- Sandbox-tested: a throwaway `$HOME` with a clone of the repo; sudo,
  pacman, yay, systemctl, nvim and dconf stubbed; stow, git,
  oh-my-zsh, the AUR RPC and the wallpaper fetch real.
  - Planted failures (a name gone from the repos, a package failing to
    install, a real file and a foreign symlink in stow's way) were each
    named in the summary, and the rest of the run completed.
  - The curl-style `bash <(...)` hand-over worked.
  - That test caught three more bugs, fixed above:
    - `grep` with no matches under `pipefail` failed the stow step on
      every re-run;
    - an exported `ZSH` broke the oh-my-zsh installer;
    - a missing `model name` in cpuinfo could fail preflight.
  - A second run right after was clean.

  Not covered: real root. The first real check is a blank machine or VM.
- Docs: README Quick Start, `docs/ARCHITECTURE.md`'s step-by-step
  (rewritten; it still described iwd, a ZedMono download and
  `brew install pnpm`), plus a `vayu-verify` section.

## 2026-10-04 (vayu-verify: does this machine match the repo?)

- New `packages/manifest.sh`, sourced by both `install.sh` and
  `vayu-verify`, so what gets set up and what gets checked can't drift
  apart. It holds the system and user units to enable/start, disable or
  mask, the user's groups, ufw rules, Homebrew formulae, zsh plugin
  clones and dconf keys.
- Compared with this machine, the old installer was missing: user units
  `mpd.service` and `ydotool.service`; system `fstrim.timer` and
  `systemd-timesyncd` (archinstall defaults, now explicit); the `input`
  group, needed for ydotoold's `/dev/uinput` (ydotool's own udev rule);
  and `ufw enable`. ufw.service alone doesn't turn the firewall on, so a
  fresh install had the KDE Connect rules but no active firewall.
- `scripts/.local/bin/vayu-verify` checks, read-only and without sudo:
  - packages installed;
  - a dry-run restow is clean;
  - `system/apply.sh --check`;
  - greetd and tuigreet-ace;
  - every unit in the manifest is enabled, active, disabled or masked as
    listed;
  - ufw is on with its rules;
  - groups, login shell, oh-my-zsh and plugins, TPM, the pnpm shim, brew
    formulae, the Claude Code hook, dconf keys and a wallpaper.

  It prints failures only (`-v` for everything), exit 1 if any.
- First run here found real drift:
  - `zenity` and `terraform` not installed;
  - `~/.config/systemd/user/tmux.service` never linked (a restow since
    the 2026-10-01 stow change didn't happen here);
  - `docker.socket` failed. The kernel was upgraded to 7.2.8 at 08:28
    while 7.2.7 is still running, so its modules (nf_nat) are gone and
    dockerd can't set up iptables. A reboot fixes it.

## 2026-10-04 (package lists: missing runtime deps, stale scenefx0.4)

- Audited the lists against what the configs run. Every command in the
  repo's scripts and configs was mapped to its owning package, and each
  was checked against the dependency closure of `pacman.txt` +
  `aur.txt`. `pactree` isn't installed (pacman-contrib), so the closure
  came from `pacman -Qi`.
- Missing outright: `mpv`. `music-search.py`'s video mode runs it, but
  it was only installed as an orphaned dependency (Required By: none),
  so `pacman -Rns $(pacman -Qdtq)` would have removed it.
- Present only as another package's dependency, now listed directly:
  `playerctl` (sway media keys; via waybar), `wtype` (via wofi-emoji),
  `upower`, `ffmpeg`, `curl`, `dconf`, `file`, `xdg-utils`,
  `python-gobject` + `gtk3` (`bar-events.py`,
  `notification-history.py`).
- Installed by hand here and now listed: `7zip`, `dart`. Not listed:
  `sddm`, `sddm-sugar-dark` and `qt6-virtualkeyboard`, left from the
  SDDM setup that greetd replaced, and `wlogout`, which nwg-bar
  replaced (nothing references it).
- `scenefx0.4` dropped from `aur.txt`: swayfx 0.6 depends on
  `scenefx0.5`, and 0.4 (plus `wlroots0.19`, which only it needs) was a
  leftover orphan. A fresh install would have built both from source
  for nothing.
- Not installed on this machine though listed (on purpose, see their
  entries): `zenity`, which the waybar brightness slider needs, so that
  slider is broken here right now; and `terraform`. Re-running
  `install.sh` installs them.
- Every name still resolves: `pacman -Si` for each official one, the
  AUR RPC for the AUR ones.

## 2026-10-04 (system/: root-owned files the installer never set up)

- An audit of `/etc` against the repo (unowned files, and `pacman -Qkk`
  for modified package configs) found settings no installer step
  created. A fresh install would silently have lacked them:
  - the lid-close auto-poweroff hook and its config: kept in `systemd/`
    as "reference copies", installed by hand, never by `install.sh`;
  - `vm.swappiness=10` (`/etc/sysctl.d/99-custom.conf`);
  - the zram config (`/etc/systemd/zram-generator.conf`, lz4);
  - pacman's `Color`.
- New non-stow `system/` dir mirrors `/`: `system/etc/X` installs to
  `/etc/X`. `system/apply.sh` installs what differs (755 if executable
  in the repo, else 644), reloads what changed (`sysctl --system`,
  `daemon-reload`, logind HUP) and enables `Color`. `--check` lists the
  differences without sudo. The lid hook and its config moved there
  (`git mv`). So did the logind lid drop-in and greetd's PAM file,
  which `install.sh` used to write from heredocs.
- `systemd/.stow-local-ignore` existed only to keep the lid files out
  of `~`, so it's gone. `dotfiles-stow-packages` skips `system/`.
- On this machine, logind's lid setting lives in `logind.conf` itself.
  The drop-in sets the same values, so applying it changes nothing.
  `99-sysctl.conf` duplicates `99-custom.conf` and isn't carried over.
- Verified: `system/apply.sh --check` flags exactly the 3 expected
  differences here: the lid files (header comments updated) and the
  logind drop-in that isn't installed yet.

## 2026-10-04 (wallpaper waits for the network at boot)

- 7 of 52 logged wallpaper runs fell back instead of fetching. Each was
  the timer's `Persistent=true` catch-up at boot, run by the lingering
  user manager before Wi-Fi was up. The log shows "connectivity: none",
  or "unknown" followed by curl's "Could not resolve host" (today,
  07:38). With a daily timer, that means no new wallpaper for the day.
  As with update-check, `After=network-online.target` in
  `wallpaper.service` doesn't help in the user manager.
- `fetch_wallpaper.sh` now waits up to 60 s with `nm-online` first. When
  already online it returns in ~20 ms, so the waybar click doesn't get
  slower.
- Verified: online, a normal run applied a new image. With `nm-online`
  stubbed to fail and `nmcli` reporting "none", it logged the wait,
  then fell back to the last good wallpaper as before.

## 2026-10-04 (wallpaper never repeats an image)

- `Archive/` was about half duplicates: 61 files, 32 distinct images,
  one saved 12 times. Random index+market picks kept landing on the
  same photo, since markets share photos and an index points at a
  different day every day. The lock screen shows `current.jpg`, so it
  repeated them too.
- `fetch_wallpaper.sh` now keeps a history in
  `~/Pictures/Wallpapers/.seen` (TSV): Bing's image ID (`GrizzlySwim`
  from `OHR.GrizzlySwim_EN-US...`, the same in every market) and the md5
  of every wallpaper applied. It isn't pruned with the archive. It's
  read into two bash hash tables once per run. It grows a line a day,
  so SQLite would add a dependency and no speed. A first run seeds it
  with the md5s already on disk. It skips any image whose ID or md5 is
  in the history. If everything Bing offers has been used, it keeps the
  current wallpaper and says "No new wallpaper available yet".
  Network failures still fall back to the last good wallpaper.
- Speed: one lookup takes ~1.5 s, so going through candidates one at a
  time could take ~90 s once most were used. All 160 index+market
  lookups now go out as one parallel curl (`-Z`, measured 1.4 s), and
  only the chosen image is downloaded. A run takes ~3.5 s. Those 160
  lookups cover only ~27 distinct photos, a few new each day, so
  repeated clicks will eventually hit "No new wallpaper".
- Archive files are now named after the image ID
  (`wallpaper-20261004-BearsEars.jpg`).
- On this machine: deleted the 29 duplicates (kept the oldest copy of
  each md5) and seeded `.seen` with the 32 remaining images. The 4 of
  them still among Bing's current 27 got their IDs by downloading those
  27 and matching md5s.
- Verified in a throwaway home with a copy of the archive: 5 runs gave 5
  new images, and AmberHall/GrizzlySwim were skipped as md5 matches with
  old files. A one-market build showed "No new wallpaper available
  yet". With curl stubbed to fail, it fell back after 3 lookup rounds.
  Then a live `systemctl --user start wallpaper.service` applied
  BearsEars in 3.5 s.

## v1.15.1-nightly -- 2026-10-01

## 2026-10-01 (update check runs with sway and waits for the network)

- The update check failed 32 of its last 37 runs ("Could not resolve
  hostname github.com"). The user manager lingers, so its
  `default.target` is reached at boot: the check ran before login, with
  no sway for its notification or nwg-bar prompt, and ~4 s before Wi-Fi
  connected (every recent boot). `After=network-online.target` didn't
  help: in the user manager that target doesn't track the real network.
- `update-check.service` is now `WantedBy=sway-session.target`,
  `PartOf=graphical-session.target` and `Type=exec`, so it doesn't hold
  up startup. `update-check.sh` waits for NetworkManager (`nm-online -t
  60`) and retries the fetch 3 times, 10 s apart. `install.sh` enables it
  without `--now`.
- Found on the way: `systemctl --user reenable` (or `disable`) on a
  stow-linked unit also deletes the unit's symlink, since it points
  outside systemd's search path. Restored with stow. No repo script
  disables user units.
- Verified: started through systemd, it fetched and logged "up to date"
  in 3.8 s. With nm-online and git stubbed to fail, it tries 3 times (20
  s), logs it and exits 0.

## 2026-10-01 (one stow package list; update notices login-screen changes)

- `update-apply.sh` ("Update Now") had its own package list, excluding
  only packages/, docs/ and hidden dirs. The next update would have stowed
  `greeter/` (`~/apply.sh`, `~/config.toml`, `~/vtrgb`, `~/README.md`) and
  the docs site's `assets/` + `_layouts/` into ~. Not triggered yet: the
  update check never got that far (next entry).
- `scripts/.local/bin/dotfiles-stow-packages` is now the one list.
  `install.sh` and `update-apply.sh` both run it from the repo, and
  `update-apply.sh` stops if it lists nothing.
- `greeter/` needs sudo, so a restow can't install it. `update-apply.sh`
  now notifies "Login screen changed: run greeter/apply.sh" when a pull
  touched it.
- Verified in a throwaway home, updating a v1.14.0 clone to HEAD with
  notify-send/swaymsg/makoctl/systemctl stubbed: no greeter/assets/_layouts
  links, the login-screen notice on the first run, none on a re-run.

## 2026-10-01 (docs: sway-session.target in ARCHITECTURE)

- `docs/ARCHITECTURE.md`'s exec-order section still said sway's first
  exec is `dbus-update-activation-environment`. It now names
  `sway-session.sh` and explains the target: why `PartOf=` did nothing
  before (kdeconnect dumped core every 2 s between logout and login,
  seen in this boot's journal), and that new Wayland-client units should
  be `PartOf=graphical-session.target`.

## v1.15.0-nightly -- 2026-10-01

## 2026-10-01 (stow: tmux.service linked, __pycache__ ignored)

- A restow of `scripts` would have linked `__pycache__` (gitignored,
  but stow doesn't read .gitignore) into `~/.local/bin`.
  `scripts/.stow-local-ignore` now skips it, alongside stow's defaults, the
  same way `systemd/` does.
- `~/.config/systemd/user/tmux.service` was still missing (noted in earlier
  entries). It's linked now, and still not enabled.
- Verified: a dry-run restow of all 20 packages has nothing left to link.

## 2026-10-01 (sway-session.target: user services stop with sway)

- Health check found `xdg-desktop-portal-luminous` failed. It had died
  when sway exited on a logout, and systemd kept restarting it with no
  compositor ("NoCompositor") until it hit the start limit.
- Root cause: `graphical-session.target` was never active, so
  `PartOf=graphical-session.target` did nothing. That covers the idle
  units, bar-events, kdeconnect, phone-events and the portals. The user
  manager lingers across logout, and `WAYLAND_DISPLAY` stayed in its
  environment, so they all outlived sway.
- `sway-session.sh` (run from sway's config, replacing the bare
  `dbus-update-activation-environment --all`) imports the environment,
  starts the new `sway-session.target` (binds graphical-session.target),
  waits for sway's shutdown IPC event, then stops the target and unsets
  the display variables. Nothing is enabled under graphical-session.target,
  so starting it doesn't start anything twice.
- Verified live: both targets active, 0 failed user units. The shutdown
  watcher returns within ~25 ms of a headless sway exiting. The full logout
  path is proven on the next logout.

## 2026-10-01 (login screen: no temp files, re-runnable apply.sh)

- `tuigreet-launch` wrote its filled-in config to a temp file and deleted
  it after tuigreet exited. If the greeter was killed first (greetd at
  shutdown, or a killed test run), the file stayed: 18 had piled up in
  /tmp. Now the config goes to tuigreet on fd 3 and the launcher `exec`s
  it, so there's no temp file and no wrapper process. A missing config falls
  back to tuigreet's own default.
- `apply.sh` is cheap to re-run: `mkinitcpio -P` only when the font or
  `FONT=` changes, and tuigreet-ace is rebuilt only when the version or
  the patch changes (stamp in `/usr/local/share/tuigreet-ace/build-id`).
  The cargo build now uses its own `--target-dir` inside the temp dir.
- Removing the icons from the font needs one `apply.sh` run to reach the
  installed font. Verified with a dry run (sudo stubbed): download,
  checksum, patch, build, installs.

## 2026-10-01 (login screen: centred, "Ace", 12-hour date, no icons)

- On the real screen the one-cell icons read as letters: the clock as
  "G", the calendar as "≡", the bolt as "S". Dropped them. The title is now
  `Ace · NN%` (`· charging` added while charging; just `Ace` with no
  battery), and the clock reads `01:16 AM  ·  Thu 01 Oct 2026`, 12-hour
  like waybar. `build-console-font.py` only rounds the box corners now, so
  ΄ ΅ ΐ ΰ ⌐ ⌠ ⌡ ₧ are back. The installed font keeps the unused icons until
  `apply.sh` runs again.
- The clock and box were half a cell apart horizontally, because the old
  clock text was 23 cells wide (odd) over a 44-cell box. The new text is 28
  cells. They also sat in the top third of the screen. tuigreet puts the
  clock on row `window_padding`, then draws the box as if that area didn't
  exist, which lifts the box by the same padding. So the clock and box
  couldn't both be centred.
- Fix: `greeter/tuigreet-center-box.patch` makes `get_rect_bounds` return
  absolute coordinates. `apply.sh` builds tuigreet 0.11.1 with it (tarball
  sha256-pinned to Arch's) as `/usr/local/bin/tuigreet-ace`, out of
  pacman's way. `window_padding = 16`: box rows 18-26 of 45 (dead centre),
  clock on row 16. If the binary is missing, `tuigreet-launch` runs stock
  tuigreet with padding 0 (box still centred, clock on the top row).
- Verified with `--mock` at 160x45 (both binaries). Pending: real boot.

## 2026-10-01 (login screen: Mocha Rosé tuigreet theme)

- The mockup sessions only produced an HTML preview, so the login
  screen hadn't changed. `greeter/` now installs the chosen look
  (`greeter/apply.sh`, called by `install.sh`; not stowed):
  true black background, a rounded box, the clock just above it with
  clock and calendar icons, no key-hint line, `•` for the password, and the
  title `ace at <battery icon> NN%` plus a bolt while charging.
- tuigreet can't do rounded corners or icons, so `build-console-font.py`
  patches Terminus 12x24. Its 512 glyph slots are full, so the eight icons
  replace ΄ ΅ ΐ ΰ ⌐ ⌠ ⌡ ₧. They're at Nerd Font code points. Every tty gets
  this font and the Catppuccin Mocha palette (`vt-palette.service`).
- The battery title is read when the greeter starts (at boot and on logout)
  and isn't live. With a config file present, tuigreet ignores
  `--custom-title`, so `tuigreet-launch` runs it on a filled-in copy.
- The font is loaded in the initramfs (consolefont hook), so `apply.sh` runs
  `mkinitcpio -P`. `systemd-vconsole-setup` doesn't run again later.
- Verified with `tuigreet --mock` at 160x45: clock 2 rows above the box.
  Pending: first real boot into it. Rollback is in `greeter/README.md`.
- Packages: `+terminus-font`.

## 2026-09-30 (login: greetd + tuigreet replaces SDDM)

- SDDM's greeter runs on Xorg, and that X server stayed up as root for
  the whole sway session (Xorg ~80 MB, plus sddm and sddm-helper ~45 MB).
  Now greetd + tuigreet on tty1: a text greeter that exits at login.
- `install.sh` writes `/etc/greetd/config.toml` and `/etc/pam.d/greetd`
  (the package's file plus the gnome-keyring lines SDDM's PAM had, so the
  login keyring still unlocks), disables sddm, enables greetd. The sway
  command sets the `XDG_CURRENT_DESKTOP=sway:wlroots:swayfx` etc. SDDM
  derived from `sway.desktop`; the portals pick backends from it.
- Packages: `+greetd greetd-tuigreet`, `-sddm qt6-virtualkeyboard`
  (only SDDM's on-screen keyboard used it), AUR `-sddm-sugar-dark`.
- Pending: first login through greetd after a reboot; then remove sddm.
  Rollback from a tty2 login: `sudo systemctl disable greetd && sudo
  systemctl enable sddm`.

## 2026-09-30 (idle units start with sway, not before it)

- `swayidle.service` and `swaylock-on-sleep.service` were
  `WantedBy=default.target`, so the user manager started them at login
  before sway existed: each crash-looped ~9 times ("Unable to connect to
  the compositor") until sway restarted them, and `swayidle-startup.sh`
  needed `reset-failed` to get past the start limit. They, and
  `sway-audio-idle-inhibit.service`, now have no `[Install]` (the
  `bar-events` pattern) and are started only by sway's config.
  `swayidle-startup.sh` is now "start unless caffeine is on".
- Gotcha: `systemctl --user disable` on a stow-symlinked unit also deletes
  the unit's own symlink in `~/.config/systemd/user` ("linked" unit).
  `stow -R systemd` puts it back.
- Tested both caffeine branches live. Pending: a cold boot should show
  no swayidle/swaylock-on-sleep failures in `journalctl --user -b`.

## 2026-09-30 (post-reboot check; drop no-op cliphist exec)

- Verified v1.14.0 after a cold boot: waybar, bar-events, phone-events,
  mako, batsignal and kdeconnectd up; no failed units; dockerd not running
  (socket only). Idle process launches ~22 per 30 s, down from ~47.
- Removed `exec cliphist store` from sway/config: with nothing on stdin at
  login it exits immediately. The two `wl-paste --watch cliphist store`
  lines do the actual recording.

## v1.14.0 -- 2026-09-29

## 2026-09-29 (waybar vanished at login: RT signal before its handler)

- After the reboot there was no bar. `bar-events.service` starts beside
  waybar and sends every capsule's refresh signal 0.3 s later; on a cold
  boot waybar hadn't installed its handlers yet, and SIGRTMIN+N's default
  action is to terminate (no core dump, nothing logged). Reproduced:
  `pkill -RTMIN+8 waybar` every 10 ms across a waybar start killed it.
- New `waybar-signal N` (pure bash, launches nothing) only signals a
  waybar whose `/proc/<pid>/status` SigCgt shows it already catches that
  signal; a starting waybar runs each script once anyway. `bar-events.py`
  does the same check natively (and no longer forks `pkill` per refresh).
  All other senders -- sway's Caps/Num Lock release binds,
  `keylock-toggle.sh`, `swayidle-startup.sh` (also runs at login),
  `caffeine-toggle.sh`, `theme-toggle.sh`, `notification-mode.sh` --
  switched to it, by full path (sway's PATH lacks ~/.local/bin).
- Tested: the same 10 ms barrage through `waybar-signal` left waybar
  alive; three waybar + bar-events simultaneous starts all survived;
  signals still reach a running waybar (8-14). Also finished the event
  tests pending from the previous entry: a real container start/stop took
  both docker capsules 0 -> 1 -> 0 with the daemon started on demand, and
  a color-scheme flip sent exactly one theme refresh per change.

## 2026-09-29 (bar capsules are event-driven: nothing polls)

- New `bar-events.py` (user unit `bar-events.service`, started by sway
  after waybar) is the one place that turns "this changed" into "refresh
  that capsule". It sleeps in a GLib main loop on D-Bus subscriptions:
  mako's `NotificationClosed` (bell), GSettings `color-scheme` (theme),
  user systemd `swayidle.service` state (caffeine), KDE Connect's
  device/battery/daemon signals and kdeconnectd joining or leaving the
  bus (phone), system systemd `docker.service` state plus `docker
  events` start/die while it runs (docker). systemd's `Subscribe` works
  unprivileged, so no root hook is needed. Bursts collapse into one
  refresh 0.3 s after the last event.
- Every custom waybar capsule is now `"interval": "once"` plus its
  signal (docker got signal 14). The KDE Connect refresh added to
  `phone-events.py` in the previous entry moved here.
- tmux runs no status jobs: the docker pill shows `@docker_count`, which
  `bar-events.py` sets on each change (and `--tmux-docker` once when
  tmux.conf loads). `docker_status.sh` is gone; `status-interval` only
  redraws the clock.
- waybar's network module is netlink-driven; its timer only refreshed
  signal strength, now every 30 s instead of 2. The speed meter keeps
  2 s: a rate has to be sampled.
- Tested live: 20 s idle ran no capsule script at all. A closed
  notification, a KDE Connect battery signal and a swayidle stop/start
  each re-ran exactly their own capsule right after.

## 2026-09-29 (idle wake-ups: 15 process launches a second down to ~2.4)

- Measured idle process launches (`processes` in /proc/stat): 445 in
  30 s. Two things made most of them:
- tmux-continuum's auto-save is a `#(continuum_save.sh)` job in
  status-right, run every 5 s status tick: 22 processes each time just
  to find 15 minutes hadn't passed. Saving is now the
  `tmux-autosave.timer` user unit (resurrect's `save.sh quiet` every
  15 min, skipped when no tmux server runs; enabled by install.sh).
  status-right is set after tpm so it replaces the hook continuum adds,
  and `@continuum-save-interval` is 0 in case it comes back. continuum
  still does the auto-restore at server start.
- The phone capsule ran `phone-status.sh` every 10 s at 32 processes a
  run (`busctl | cut | tr` per property). Parsing moved into bash and
  properties are read several per busctl call (12 a run, same output).
  `phone-events.py`, already watching KDE Connect's D-Bus signals,
  now also refreshes the capsule (waybar signal 13) on reachable, pair,
  name, battery, pairing-request and device-list changes, debounced
  0.3 s; the poll is a 60 s fallback. Tested with a fake battery
  `refreshed` signal: the capsule re-ran right after it.
- `keylock-status.sh` (6 -> 1 process a run) and
  `notification-history-status.sh` (6 -> 4) read files in bash instead
  of `ls`/`head`/`cat`. Same output.
- Result: 71 launches in 30 s. Found on the way: resurrect deletes its
  own save when two land in the same second (it compares the new file
  with itself through `last`) -- only reachable by saving twice within
  a second, so left upstream's.

## 2026-09-29 (tmux: docker capsule no longer empty)

- Since docker became socket-activated its daemon is usually stopped,
  and tmux's `docker_status.sh` printed nothing then -- but the pill
  (caps, fill, padding) lives in tmux.conf, so the bar showed an empty
  blue capsule. It now always prints the icon and count (0 while the
  daemon is stopped), same as waybar's capsule, and still only runs
  `docker ps` once `docker.service` is up so the bar can't wake docker.
  Checked by rendering the bar in a pty on a `-L` test server.

## 2026-09-29 (/boot gets its boot-time fsck)

- After the reboot the kernel still warned that the `/boot` FAT volume
  was not properly unmounted. fstab asks for a check (pass 2), but
  `dosfstools` wasn't installed, so there was no `fsck.fat` and systemd
  skipped the check silently on every boot. Added `dosfstools` to
  `packages/pacman.txt`. Post-reboot checks: `resume=` is gone from the
  kernel command line, no failed units, userspace boot 3.9 s (was
  11.3 s), docker socket-activated, 4 GB swapfile + 4 GB zram.

## 2026-09-29 (waybar: capsules update on events, not polls; faster boot)

- Caps Lock and Num Lock were polled every second, and theme and
  caffeine every 5 s, although they only change when you press or click
  something. Now whatever changes them signals waybar: sway
  `--release` binds on Caps_Lock/Num_Lock (the key itself still
  toggles), `keylock-toggle.sh`, `theme-toggle.sh`, `caffeine-toggle.sh`
  and `swayidle-startup.sh`. Slow fallback polls (30 s and 60 s) stay in
  case something else changes them. The bell and docker capsules poll
  every 10 s instead of 5. That's about 2.5 fewer process launches a
  second from waybar. Tested live: pressing Caps Lock showed and cleared
  the capsule within 0.6 s, and the LED toggled both times.
- Boot: `docker.service` and `NetworkManager-wait-online` held up
  graphical.target by 7.4 s (of 11.3 s userspace). They're off the path
  once docker is socket-activated (previous entry). systemd-boot's menu
  timeout goes to 0; hold Space at boot for the menu.
- Measured and left alone: the kernel stage only looks like 10.5 s
  because the clock was already running at hand-off. Kernel plus
  initramfs take ~0.6 s, so a systemd initramfs would gain nothing.
  phone-events.py's `journalctl -f` ring watcher shows 69 MB RSS, but
  only ~0.7 MB is its own; the rest is page cache from the journal
  files, which the kernel reclaims when needed, and KDE Connect has no
  D-Bus signal to replace it.

## 2026-09-29 (lighter desktop: no tray applets, docker on demand)

A performance pass over what runs all the time:
- `nm-applet` and `blueman-applet` (with its `blueman-tray`, ~170 MB
  together) no longer start with sway. Waybar has no tray, so they showed
  nothing. WiFi secrets live in NetworkManager (psk-flags=0 on every saved
  network), bluez powers the adapter on by itself, and blueman-manager
  D-Bus-starts its applet when opened (for PIN pairing) and stops it on
  close. Checked after stopping them: WiFi connected, Bluetooth powered.
- Docker starts through `docker.socket` on first use instead of at boot.
  No container has a restart policy, so nothing is lost, and boot no
  longer waits on `docker.service` (1.5 s) or pulls in
  `NetworkManager-wait-online` (5.8 s). The waybar docker capsule only
  runs `docker ps` while the daemon is up; otherwise its 5-second poll
  would start docker straight away.
- The notification bell's history count uses `jq` instead of starting
  Python every 5 s: 53 ms to 13 ms a run.

## 2026-09-29 (stability pass: hibernate fully gone, stuck phone media card)

A full stability pass (same checks as `v1.0.0`'s) found:
- Hibernate was masked on 2026-08-30 (the amdgpu resume crash, see
  ARCHITECTURE.md) but its setup was still there: `resume=`/
  `resume_offset=` on the kernel command line, the `resume` initramfs
  hook, and a 12 GB swapfile sized for a hibernation image. All removed;
  the swapfile is now 4 GB of plain overflow behind zram.
- The installed lid-timeout hook in `/etc` had picked up hibernate verbs
  and pointed at a Papirus icon that no longer exists. The repo copy
  (suspend only, AdwaitaLegacy icon) is the right one and goes back to
  `/etc`. `/etc/lid-timeout-poweroff.conf` was still in test mode
  (`TIMEOUT_SECONDS=60`, `DRY_RUN=1`), so the 30-minute auto-poweroff
  only ever sent a notification; it gets the repo's 1800 s / real mode.
- systemd's TPM NvPCR units failed every boot: they need a systemd
  initramfs and this one is mkinitcpio's busybox one. Nothing uses
  measured boot here, so `install.sh` now masks them.
- `/boot` was mounted world-readable (fmask/dmask 0022), which
  `bootctl` flags as a security hole for the random seed. Now 0077.
- KDE Connect's forwarded phone notifications ask never to expire, so a
  phone media player's Previous/Play/Skip card stayed on screen for as
  long as music played. mako now ignores that request for the daemon's
  notifications only (`desktop-entry=org.kde.kdeconnect.daemon`), so
  they fade after 6 s; phone-events.py's ring and pairing prompts still
  stay until answered. Tested both with real notifications.
- The previous entry's `tmux.service` link wasn't actually on disk.
  Restowed `systemd` (it stays un-enabled, as intended), and removed a
  dangling `~/.local/bin/__pycache__` link to a gitignored dir.

Everything else is clean: git in sync with origin (branches and tags),
stow dry run has nothing to do, exactly one sway/waybar/mako/swaybg/
kdeconnectd, no failed user units, sway/mako/waybar/kitty configs valid,
all 46 scripts pass their syntax check, every waybar status script
returns JSON, `keybind-search.py --check` OK, tmux.conf loads cleanly and
idempotently on an isolated server, and the wallpaper archive sits at
its 60-file cap.

## 2026-09-29 (repo hygiene: nothing stray in ~)

A dry run of `install.sh`'s own `stow` call found three problems:
- `systemd/lid-timeout-poweroff{,.conf}` sat in the package root, so stow
  linked them into `~` as stray files. They're reference copies of
  root-owned files that live in `/etc` (system-sleep hooks only run from
  there). `systemd/.stow-local-ignore` now skips them, and the two links
  were removed from `~`; the real `/etc` files are untouched.
- `tmux/palettes/` (the Rose Dusty swatchbooks and their generators) would
  have been stowed as `~/palettes`. Moved to `docs/tmux-palettes/`, and
  added to `_config.yml`'s exclude list so the docs site still doesn't
  publish them.
- `~/.config/systemd/user/tmux.service` had never been linked (the unit
  was added after `systemd/` was first stowed, the gotcha noted in
  ARCHITECTURE.md). Restowed.
The same dry run now reports nothing to do.

## v1.13.0-nightly -- 2026-09-29

Everything from here down to `v1.12.0-nightly` below, on `development`
(Nightly channel) only -- not merged to `main`/Stable yet. MINOR bump: a
visual and behaviour pass across the desktop. Danger is one dark red
everywhere; notifications fade on their own (low 2 s, normal 3 s,
critical 6 s) while the phone ring, pairing request and battery warnings
stay; wofi popups use fixed heights so they can't come up cut short; a
pairing reject shows one notification. In waybar: a larger volume icon, a
filling-sun brightness icon, fixed-size brightness/volume capsules, one
8px gap inside each of the three parts, and every capsule's contents
centred to the pixel. Checked live: no failed units, no new errors in
this boot's logs, every script passes its syntax check, and every waybar
status script returns valid JSON.

## 2026-09-29 (waybar: contents centred in every capsule)

Measured every capsule on a temporary solid background (the visible gap
from icon/text to the capsule edge, on all four sides). Icon glyphs carry
uneven side bearings, so equal padding left some off-centre: power 12/8,
bell 12/9, caffeine 9/12, wallpaper 9/11, bluetooth/theme 12/11,
time/battery 13/12. Per-capsule padding now gives 12/12 on every static
capsule. Workspace numbers sat 1px high because the underline is a 2px
bottom border; a matching transparent top border centres them (11/11).
What's left is at most half a pixel, and can't be split: an odd number of
spare pixels (the 31px capsule height against an even-height glyph, or
GTK centring changing text inside network speed/brightness min-width).

## 2026-09-29 (waybar: three parts, one gap)

The bar is three parts (left, centre, right), and every capsule inside a
part is now the same 8px from its neighbour. Before, per-module margins
gave a mix of 9, 11, 13, 19 and 21px gaps that split each side into
sub-clusters. All side margins are gone; waybar's `spacing` (8) sets the
gap, and only the bar's two ends keep a 4px margin, matching the top.
Measured from screenshots: every gap matches, including Caps Lock when
it appears, the left and right edges are both 4px, and the centre part
sits exactly at the middle of the screen.

## 2026-09-29 (brightness and volume capsules: fixed size)

The brightness and volume capsules no longer grow and shrink as the
number changes. Both are 60px (`min-width`), the smallest width that
holds "Muted", the widest text, with the usual 12px padding, so there's
no excess. Content stays centred. Measured from screenshots at
brightness 5/50/100% and volume 5/60%/muted: both are the same width
every time, and the left and right gaps match within 1px. Height was
already fixed by the bar (31px in every state).

## 2026-09-29 (brightness icon: a filling sun)

The waybar brightness icon was a set of pie slices, which read as a clock
at low levels. It's now Material's brightness sun, which fills as the
level rises: outline up to a third, half-filled to two thirds, full
above that. At 125% (`rise='-1pt'`) it matches the volume icon beside
it, and screenshots show it centred on the digits at low, medium and
high brightness, with the digits at the same height as the volume
module's.

## 2026-09-29 (larger volume icon)

The waybar volume icon is 150% (a Pango span on `{icon}` and on the
muted glyph), so it's no longer smaller than the brightness icon next to
it. On its own the bigger glyph pushed the percentage 2 px down and sat
2 px above the text's middle; `rise='-2pt'` fixes both. Measured from
screenshots: at low, medium, high and muted the icon and text share one
centre line, the digits sit at the same height as the brightness
module's, and the bar is still 41 px tall. The same span was once
recorded as breaking the icon, but the real cause then was the
threshold-object `format-icons` bug.

## 2026-09-29 (danger is dark red everywhere)

Error notifications had a peach (orange) border, and other danger states
used Catppuccin's pinkish red `#F38BA8`. Danger is now one dark red,
`#DC2626`, in every place:
- mako's error/critical border (was peach)
- waybar's critical battery and disconnected network, plus a new urgent
  workspace style
- sway's urgent window border (was sway's built-in `#900000`)
- swaylock's wrong-password ring and text
- rmpc's error lines
- the Docker picker's Stop and the power menu's Power off
`#D20F39` (Catppuccin Latte red) was darker but too hard to read as
waybar text. `#F38BA8` stays as the focus accent (workspaces, focused
window border, power button), which isn't a danger signal. Peach stays
for warnings (low battery, Caps Lock, picker commands).

## 2026-09-29 (popups keep their height; notifications fade)

The pairing dialog sometimes came up cut down to just its prompt, and a
rejected pairing left a notification on screen that never went away.
- **Popups use a fixed `--height` instead of `--lines`.** wofi sizes a
  `--lines` list from the rows it has when it first draws. Rows piped in a
  moment later (every script popup) sometimes left the list one row tall.
  Reproduced with delays of 0.05 s and 0.15 s; a fixed height drew every
  row each time. Each height matches what `--lines` used to draw, measured
  from SwayFX's layer-surface size: pairing dialog 200 px, calculator
  100/150, music query 100, music results 752, notification history 752,
  keybinding search 680. The pairing dialog and the `Super+Ctrl+a` action
  picker also skip wofi's cache, which had been moving Reject above Accept.
- **Notifications fade:** low after 2 s, normal 3 s, critical 6 s, and
  6 s for ones with a button (Undo, Open). Critical used to never fade.
  The phone ring and the pairing request (`-t 0`) and batsignal's battery
  warnings still stay until they're dealt with. History (`Super+Shift+n`)
  keeps everything.
- **A reject shows one notification.** KDE Connect followed it with
  "Pairing request expired" and a critical "Pairing failed: Cancelled by
  user", which is what stuck. `phone-events.py` now skips both for 10 s
  after its own Reject. A real expiry is still announced.

## v1.12.0-nightly -- 2026-09-29

Everything from here down to `v1.11.1-nightly` below, on `development`
(Nightly channel) only -- not merged to `main`/Stable yet. MINOR bump: a
new capability, phone <-> laptop sync through KDE Connect. It covers the
phone picker (`Super+Shift+o`), the waybar phone module, received files
and clipboard notifications, the pairing flow with Accept/Reject, remote
input via xdg-desktop-portal-luminous, and "Ring my laptop" with your own
song, which `Super+Ctrl+a` always stops. Also moves the keybinding-registry
entry back under `v1.11.0-nightly`, the release it shipped in. See the two
entries just below.

## 2026-09-29 (phone ring: always stoppable)

The first real "Ring my laptop" played the song for 24 s and couldn't be
stopped: clicking the notification and `Super+Ctrl+a` did nothing, and the
power key was the only way out. The logs show no stop request reached the
ring code in those 24 s, and no other notification appeared. Both paths
work when tested now, so the exact trigger isn't known. Suspected: the ring
code asked KDE Connect for the phone's name (no D-Bus timeout) while KDE
Connect was busy with the ring request, and the 60 s limit only started
once the notification was up. Now nothing can hold up a stop:
- **`Super+Ctrl+a` stops a ring directly** by killing the player
  (`$XDG_RUNTIME_DIR/find-my-laptop.pid`), without going through mako.
  When nothing is ringing it opens the action picker as before.
- The 60 s limit starts with the sound. The notification (name lookup
  included) runs in its own thread, and every KDE Connect D-Bus query has a
  3 s timeout.
- The ring logs to the service journal (started / notification shown /
  stopped by what), so a failure can be traced.
- Tested at volume 0 with a real player: key, real mouse click (ydotool),
  time limit, and KDE Connect hanging for 20 s (key still stops it at 1.5 s).

## 2026-09-28 (phone <-> laptop: KDE Connect, phone picker, waybar phone module)

Laptop and phone reach each other over the phone's hotspot (or any shared
network) through KDE Connect, the same Play Store app used with GSConnect
on Ubuntu before. Paired and tested with the real phone (CMF Phone 2 Pro)
over its hotspot.

- **Daemon:** `kdeconnectd` runs as the systemd user unit
  `kdeconnect.service`:
  - `Type=dbus` + `BusName`, so "started" means actually ready.
  - `Restart=always`: a crash restarts it; a `systemctl --user stop`
    stays stopped.
  - No `[Install]`, because enabled at login it would start before sway
    exports `WAYLAND_DISPLAY` and clipboard sync would silently break.
    sway starts it after `dbus-update-activation-environment`.
  - A user D-Bus service override (`kdeconnect/` stow package) points
    activation at the unit (`SystemdService=`), so a `kdeconnect-cli` call
    while it's down starts the supervised daemon, never a stray one.
    Found live: the bus only picks the override up after a `ReloadConfig`
    (or a new login).
- **Phone picker** (`phone-picker.py`, `Super+Shift+o`, also the waybar
  click), same shape as the Bluetooth picker, every entry action + object:
  - Send file (the 40 newest files in Downloads/Pictures/Screenshots/
    Videos/Documents/Desktop), send clipboard, ring (find my phone), ping,
    unpair.
  - Browse files: mounts the phone over sftp and opens the folder the
    phone exposes (`getDirectories`, e.g. `.../storage/emulated/0`
    "Internal shared storage"; the mount root itself is always "Permission
    denied" on Android) in yazi, in its own kitty window. `xdg-open` would
    go through kitty's `shell tmux ...` and just attach tmux.
  - Accept/reject an incoming pair request; pair with a reachable,
    unpaired phone.
  - Opens in ~80 ms. Devices are listed over D-Bus (the daemon's
    `devices`, ~6 ms), not with `kdeconnect-cli --list-devices`, which
    blocks ~2 s on network discovery every call and made the popup
    noticeably late. Per-device CLI actions (`-d ID --ping` etc.) are
    fast (~30 ms) and stay on the CLI.
- **Waybar `custom/phone`** (`phone-status.sh`), in the right-hand
  device-controls cluster between docker and caffeine: the phone glyph plus battery %, a bolt while charging,
  a green border while connected, and a dimmed glyph when not. It never
  starts the daemon: `busctl tree` D-Bus-activates the service even with
  `--auto-start=no` (found live: it revived a stopped daemon every 10 s),
  so it checks `NameHasOwner` first.
- **Notifications and clipboard:** KDE Connect's own plugins. The phone's
  notifications arrive through mako, and the clipboard syncs both ways.
- **Every feature working, with feedback** (second pass, after testing
  from the phone):
  - *Remote input / presentation remote* were dropped: 307x "No such
    interface org.freedesktop.portal.RemoteDesktop". sway's portals (wlr,
    gtk) don't implement RemoteDesktop. `xdg-desktop-portal-luminous` (AUR)
    does; `xdg/.config/xdg-desktop-portal/sway-portals.conf` routes only
    RemoteDesktop to it (gtk/wlr keep the rest). KDE Connect's windows
    (the presenter pointer overlay) float instead of tiling.
  - *Files from the phone* arrived silently, because KDE Connect only
    reports finished transfers to Plasma's job tracker. `phone-events.py`
    (user unit `phone-events.service`, started by sway) watches the share
    plugin's `shareReceived` D-Bus signal and notifies: "Received from
    <phone>", name, size, folder; click opens it, "Show in folder" opens
    yazi. Bug found testing: `dbus-monitor` block-buffers into a pipe, so
    signals sat unread; it runs under `stdbuf -oL` now.
  - *Clipboard:* laptop -> phone auto-sync pushed everything copied,
    passwords included, so it's off (`autoShare=false`, per-device policy
    below). "Send clipboard" in the picker uses the clipboard plugin's
    `sendClipboard`, so it lands on the phone's clipboard (not as a shared
    text), and confirms with a preview. Phone -> laptop (Android 10+ only
    sends when you tap "Send clipboard" on the phone) now notifies with a
    preview and an Undo that restores the previous clipboard, which is
    held in memory only, never on disk. Clipboard reads are capped at
    1 MB and skip non-text: an uncapped read once spiked the service to a
    740 MB peak. Stress-tested with a 50 MB clipboard and an image: 9.8 MB
    peak.
  - *Ring my laptop* from the phone:
    - It was silent: the default ringtone is Plasma's
      `Oxygen-Im-Phone-Ring.ogg`, absent here.
    - Pointing it at freedesktop's `phone-incoming-call.oga` then gave a
      1.46 s chirp, because KDE Connect plays the ringtone once.
    - `phone-events.py` now generates a ~24 s ringtone (that ring x12 with
      0.5 s gaps, ffmpeg, `~/.local/share/sounds/`, not kept in the repo)
      and sets it per device.
    - KDE Connect gives no signal and no way to stop the ring, so the
      watcher follows PipeWire (`pactl subscribe`) for the kdeconnectd
      stream. It notifies "<phone> is ringing this laptop"; a click stops
      it by destroying that stream's PipeWire node (`pw-cli destroy`; this
      pactl has no `kill-sink-input`, found testing). The notification
      closes itself when the ring ends. A muted laptop is unmuted for the
      ring and muted again after.
    - Verified with a stand-in stream: click stops it, natural end
      dismisses, mute is restored.
    - Test pitfall: mako's own notification sound (`paplay`, a `pacat`
      stream) matched the stand-in owner at first and fed back into more
      "ringing" notifications. Production only matches kdeconnectd (by
      binary, or by `application.name` for native PipeWire streams).
  - *Per-device policy:* KDE Connect keeps plugin settings per device, so
    `phone-events.py` applies `DEVICE_POLICY` (the clipboard + ringtone
    settings above) to every paired phone at start and after pairing, and
    restarts the daemon if anything changed.
  - *`Super+Ctrl+a`* (`notification-actions.sh`) lists the current
    notification's actions in wofi, since mako's left click only runs the
    default one: Accept/Reject a pairing request, Undo a phone clipboard,
    Show in folder. `makoctl menu` parses the picker's own dash-options
    as its own (it rejected wofi's `-i`/`-p`), so the script passes itself
    back as an argument-free picker that runs wofi. Tested end to end with
    a two-action notification.
- **Install:** `kdeconnect` and `sshfs` are in `packages/pacman.txt`, and
  `install.sh` opens ufw 1714-1764 TCP/UDP. The ports were the one thing
  that blocked discovery here: the phone stayed invisible until they were
  open. The noisy ModemManager telephony plugin is disabled (no modem).

## v1.11.1-nightly -- 2026-09-28

Everything from here down to `v1.11.0-nightly` below, on `development`
(Nightly channel) only -- not merged to `main`/Stable yet. PATCH bump:
fixes and packaging, no new capabilities. The keybinding-check hook and
the global Claude notes are now versioned and set up by `install.sh`. The
lazygit theme is committed. `install.sh` no longer stows the docs site
into `~` and lists `jq`/`python`. A stray Chrome `mimeapps.list` entry was
discarded. See the entry just below.

## 2026-09-28 (Claude hook + global notes in the repo, lazygit theme, install.sh fixes)

- **The keybinding-check hook is versioned and wired up.**
  `scripts/.local/bin/claude-hooks-install.sh` registers
  `keybind-check-hook.sh` in `~/.claude/settings.json`, and `install.sh`
  runs it. It merges with jq instead of stowing the file, because Claude
  Code rewrites `settings.json` itself. It creates the file if missing,
  keeps every other setting and hook, and does nothing on a re-run.
  Tested in two fake homes (no file; a file with a theme and another
  hook) and on this machine.
- **New `claude/` stow package:** `~/.claude/CLAUDE.md`, the global
  "keybindings go through the registry, verb-first" rule, now travels
  with the repo.
- **New `lazygit/` stow package:** the Rose Dusty lazygit theme for the
  `prefix g` popup. It was written with the tmux work but never committed.
- **install.sh:**
  - The stow list skipped only `packages/` and `docs/`, so a fresh
    install would have linked the docs site's `assets/` and `_layouts/`
    into `~`. Those are excluded now.
  - `jq` and `python` were used (hooks, every `.py` picker) but not listed
    in `packages/pacman.txt`. They are listed now.
- **`mimeapps.list`:** an uncommitted change was discarded. Chrome had
  added itself as an extra "Open with" candidate for HTML under
  `[Added Associations]`. The default apps were never affected. Chrome
  may add the entry again, which is harmless.

## v1.11.0-nightly -- 2026-09-28

Everything from here down to `v1.10.0-nightly` below, on `development`
(Nightly channel) only -- not merged to `main`/Stable yet. MINOR bump: new
capabilities. There is one keybinding registry for the whole system
(sway, tmux, kitty, Zed, rmpc, script-internal keys). `Ctrl+a ?` in tmux
searches it and runs the picked binding. Every description is action +
object, and both search boxes say so. A `--check` mode plus a Claude Code
hook keep it complete.

**Stability sweep** before tagging:
- `bash -n` / `py_compile` / `zsh -n` pass on every script.
- `sway -C` is clean, and kitty's own config loader accepts `kitty.conf`.
- A fresh `tmux -f tmux.conf` server loads with no messages. The live
  server has exactly one continuum hook and no duplicated
  terminal-features/overrides.
- `--check` is OK against the live server and against the file
  (`--tmux-conf`).
- With no tmux server running, the search still builds (script keys only)
  instead of failing.
- No sway key collides with a kitty or tmux root key.
- The search builds its 482 entries in about 0.35 s.

**Improved:** the throwaway tmux servers the searcher starts (the
stock-bindings probe, and the `--tmux-conf` check) used named sockets in
`/tmp/tmux-UID`, which stayed there after each run. They now use `-S`
sockets in a private temp dir that is removed afterwards. Verified: no
sockets, dirs or processes left, and stock detection is unchanged. Dead
test sockets from this session were cleaned out of `/tmp/tmux-1000`.
Re-verified after the change: `Ctrl+a ?` -> "select window 2" -> Enter
switches the window, and the hook still passes.

## 2026-09-28 (keybindings: one registry for the whole system, tmux prefix ? searches and runs)

`keybind-search.py` (`Super+Shift+/`) is now the single registry for every
keybinding except Neovim's. It is live-parsed and backs three front-ends.

**What was wrong with the old list:**
- **Sway:** it took the *last* comment line above each bind. Several
  entries read as fragments ("states.", "obvious to the eye which button
  Tab landed on.", "Or use $mod+[up|down|left|right]").
- **Tmux:** keys were shown tmux-escaped (`\$`, `\;`), so stock
  descriptions never matched. Plugin keys (extrakto, TPM) and `prefix $`
  showed raw shell commands. `M-MouseDown…` menus slipped through the
  mouse filter. 68 unused emacs copy-mode keys were listed.
- **Everything else:** kitty, Zed and rmpc bindings, and keys inside popup
  scripts, weren't listed at all.
- **wofi:** text wasn't markup-escaped, so tmux's `<`/`>` keys broke
  rendering, and a copied selection included the `<span>` tags.

**Now:**
- **Explicit descriptions per source:**
  - sway and kitty: a `#: Description` line above each bind. `{}` expands
    to the bind's last word, e.g. `#: Switch to workspace {}`.
  - tmux: its own `bind -N`, read per table via `list-keys -N -a -P ''`.
    Stock keys are detected by diffing against a throwaway
    `-f /dev/null` server and shown as `default`.
  - Zed `// comments` or humanized action names, and rmpc action names.
  - Keys inside popup scripts: `# keybind: Source/scope | keys | desc`.
- **Readable keys everywhere:** `Ctrl+a K`, `Alt+Shift+Up`, rmpc's
  `<C-w>k` becomes `Ctrl+w k`.
- **Sway modes are detected generically**, e.g.
  `[resize mode, Super+Ctrl+r first]`.
- **`Ctrl+a ?` in tmux** (`tmux_keys.sh`) is an fzf popup over the tmux
  part of the registry. Enter *runs* the picked binding by replaying its
  keys with `send-keys -K` after the popup closes. A copy-mode key enters
  copy mode first, and `;` is escaped for the tmux command line.
- **`--check`** exits 1 on any undescribed binding or a sway/kitty key
  bound twice in one scope. `--check --tmux-conf FILE` checks the file on
  disk in a throwaway server. `--list [source]` prints a plain table.
- **Enforced for future edits:** `CLAUDE.md` (repo) and `~/.claude/CLAUDE.md`
  state the rule. A Claude Code PostToolUse hook
  (`keybind-check-hook.sh`) runs `--check` after any edit to a keybinding
  source and reports failures back.

**Verified:**
- `--check` is OK: 96 sway, 214 tmux, 1 kitty, 88 Zed, 83 rmpc.
- All 482 wofi lines parse as valid markup. `sway -C` is clean.
- `Ctrl+a ?` tested in an isolated nested tmux: "synchronized" + Enter
  turned sync on, `Alt+2` switched windows, and Esc runs nothing.
- `send-keys -K` replays `{ } " # $ ~ ' %` and `\;` correctly.
- An undocumented `bind F5` fails the tmux check. Removing kitty's `#:`
  line made the live hook report the failure, and it was restored.

## 2026-09-28 (keybindings: every description is action + object, and the search box says so)

The searches are meant to be used as **action + object** ("kill window",
"open lazygit", "raise volume"). wofi's fuzzy match is an ordered
subsequence match, so that only works if every description starts with
its verb. Many didn't: "Emoji picker", "Lazygit popup in current
directory", "Floating command prompt", "Volume down 5%", "Media: play/pause",
and Zed's "Project panel: toggle ...".

- **Rewritten** as `<Verb> <object> (details)`: 32 sway descriptions, 10
  tmux notes and the plugin notes. Examples: "Open emoji picker", "Open
  lazygit popup (current directory)", "Lower volume 5%", "Play next track",
  "Take screenshot: select a region", "Close (kill) the focused window".
  "kill window" finds the sway window too.
- **Zed:** action names are shown verb-first ("Toggle hide hidden
  (project panel)"), and Zed's wording is translated to what people type:
  "New" becomes "Create new", "Deploy" becomes "Open", "Activate" becomes
  "Focus".
- **rmpc:** verb-first names ("Raise volume", "Play next track", "Focus
  pane above").
- **`--check`** now rejects a hand-written description whose first word
  isn't a verb (`VERBS` in the script).
- **Placeholder:** both search boxes show it. wofi's prompt reads "action
  + object, e.g. kill window, open lazygit, raise volume". The tmux popup's
  ghost text reads "... kill window, split pane, rename session".
- **Documented:** the rule is in `CLAUDE.md`, `~/.claude/CLAUDE.md` and
  `docs/KEYBINDINGS.md`.

Verified: 19 typical queries were simulated against the ordered fuzzy
match, and each one's top hit is the right binding ("kill window" ->
`Ctrl+a &`, "take screenshot" -> `Print`, "open session picker" ->
`Ctrl+a s`). Every non-stock entry across all sources is verb-first. In a
nested test tmux, `Ctrl+a ?` shows the ghost text, and "kill window"
narrows 214 entries to exactly 1.

## v1.10.0-nightly -- 2026-09-28

Everything from here down to `v1.9.0` below, on `development` (Nightly
channel) only -- not merged to `main`/Stable yet. MINOR bump: new tmux
capabilities (lazygit/scratch/btop popups, a session picker with previews,
floating rename inputs, centred confirm menus, quiet save/restore) plus
stability fixes for things that broke tmux outright. See the 2026-09-28
entry just below.

## 2026-09-28 (tmux: no more tmux-inside-a-popup, quiet save/restore, stability sweep)

**The bug:** creating a session from the floating command prompt
(`prefix :` -> `new -s foo`) opened a whole second tmux *inside the popup*
and wrecked the layout. `cmd_prompt.sh` ran `tmux <typed command>` from a
shell inside the popup, and a tmux client started there attaches to the
popup's own pty. tmux's "sessions should be nested with care" guard only
checks pane ttys, so it never fired. Now the popup only *collects* the line.
The binding then `source-file`s it in the real client's context, exactly
like tmux's built-in `:` prompt. Typos are parse-checked first
(`source-file -n`) and go to mako instead of a view-mode error pane.

**Nothing in the status line any more, only mako:**
- `prefix r` no longer flashes "Reloaded!". The on-attach auto-reload
  notifies through mako too.
- `prefix C-s` / `C-r` go through `resurrect.sh`, which runs resurrect's
  scripts with a `tmux` shim on `PATH` that drops `display-message` (the
  "Saving..." spinner, "Tmux environment saved!", "Tmux restore complete!")
  but passes `display-message -p` queries. It then notifies "Sessions
  saved/restored". continuum's boot-time auto-restore uses it as well.
- Kill pane/window/session (`x`, `&`, `K`, `M-k`) are centred
  `display-menu`s instead of y/n prompts in the bar.
- Rename window/session (`,`, `R`, `$`) use the same floating input as
  `prefix :`, prefilled with the current name. The typed text is quoted,
  with `\ " $` escaped and `#` doubled, so a name like `a "b" $HOME #W`
  is kept literally.
- `prefix S` (sync panes) notifies. `Alt+1..9`, `C-S-1..6` and `prefix L`
  are silent no-ops when the window or last session doesn't exist,
  instead of printing "can't find window".

**Things that broke tmux arbitrarily:**
- **Popup shells could nest tmux too.** Bare `tmux` in the `prefix t`
  scratch shell went through the zsh `tmux()` wrapper to
  `new-session -A -s main`, putting `main` inside the popup. The wrapper
  now refuses to attach while `$TMUX` is set (`tmux`, `new` without `-d`,
  `attach`) and points at `prefix s`. `new -d ...`, `ls` and the rest pass
  through.
- **Auto-save stopped silently.** continuum only adds its
  `#(continuum_save.sh)` hook to `status-right` if it guesses no other tmux
  server is running, by counting every process whose command starts with
  `tmux`. Any `tmux` command running during a reload (a popup script, a
  `tmux set` from a shell) failed that guess. `status-right` had just been
  reset, so auto-save stopped until some later lucky reload. The config
  now appends the hook itself, only on the default socket (`%if` on
  `socket_path`), so a `tmux -L test` server can never overwrite the real
  saves. Reproduced live: after one such reload the hook was gone.
- **Options grew on every reload.** `set -as terminal-features/overrides`
  appended another copy each time the file was sourced: 13 copies of each
  after a day of `prefix r` and auto-reloads. They now use fixed array
  slots (`[90]`, `[91]`) that are simply overwritten.
- The session picker pins `switch-client`/`display` to the client that
  opened it. With several kitty windows attached, a bare `switch-client`
  moved whichever client tmux guessed.
- `systemd/.../tmux.service` (not enabled) started an unnamed session and
  a noisy save. It now uses `-s main` and `save.sh quiet`, to match.

**Also in this batch** (tmux work that was uncommitted on `development`):
lazygit / scratch shell / btop popups centred in the pane area
(`popup.sh`), the sessions-only picker with live pane previews
(`sessionizer.sh`), extrakto (`prefix Tab`), `Alt+1..9` window switching,
kitty extended keys and undercurl, a styled copy mode and menus,
`detach-on-destroy off` so killing a session moves you to the next one,
`copy-command wl-copy`, and windows named after their directory (shells)
or program (anything else).

**Verified** in an isolated nested tmux (`-L outer` driving `-L inner`
with the real config), with resurrect pointed at a scratch dir:
- `prefix :` -> `new -s two` switches the real client, and no nested
  client exists. Typo -> mako. Esc -> nothing runs.
- Picker switch, `L` with and without a last session.
- `C-s` writes a save with a clean bar. `K` kills and moves to the next
  session. `C-r` brings it back. `M-k` kills the others.
- Rename with quotes, `$` and `#` kept literally. `x` cancel/confirm.
- `tmux` typed in the scratch popup is refused.
- Two `prefix r` in a row leave the option counts flat. No errors in
  `show-messages`.
- Then on the live server: duplicates cleared, exactly one auto-save
  hook, real saves untouched. `bash -n` / `zsh -n` on every changed
  script.

## v1.9.0 -- 2026-09-19

Cut from `development` to `main`/Stable per `docs/VERSIONING.md`. Everything
since `v1.8.0`: the tmux/kitty overhaul (named `main` session, floating
command prompt, mako notifications, minimal transparent bar with the Rose
Dusty palette shared with the zsh prompt), the two lid-close/lock fixes from
`v1.8.1-nightly`, and the battery charge-limit nudges reworked (below).
Stability sweep run against `development`'s tip before the cut: `bash -n`
and `py_compile` across the changed scripts, `sway -C`, `systemd-analyze
verify` on the battery unit, a clean `tmux` config load, and the watcher
exercised against a fake `power_supply` tree (see the entry below).

## 2026-09-19 (battery limit: plug-in nudge, full scenario coverage, persisted limit)

The limit already persisted (`~/.local/state/battery-limit/threshold`, a plain
file, survives reboots), but the nudge only fired on crossing the limit while
already charging, so booting above the limit and *then* plugging in was
silent. Reworked `battery-limit-watch.sh` around a small state machine:

- **Plug in while at/above the limit** -> "Charger connected at 84% -- you're
  already past your 70% limit, charging isn't needed, unplug".
- **Plug in at 100%** -> "battery is full, no need to charge".
- **Cross the limit while charging** -> "Battery at 70% -- limit reached".
- **Reach 100% after being nudged** -> "Battery full (100%) -- please unplug".
- Silent: reminder off / garbage value, on battery, plugging in below the
  limit, and **service/boot start with the charger already in** (only a fresh
  plug-in or a real crossing nudges).
- Changing the limit re-arms it (`.notified` stores the limit it fired for);
  the picker tells you immediately if you set a limit you're already past
  while plugged, and suppresses the watcher's duplicate.
- Robustness: a 60 s tick alongside the uevents so plug/unplug during suspend
  is caught on resume; power-supply devices found by `type` instead of
  hardcoded `BAT1`/`ACAD`; exits (systemd restarts it) if `udevadm` dies.
- Verified with 20 scripted scenarios against a fake `power_supply` tree
  (boot plugged/unplugged, plug-in above/below/at 100, crossing, no repeat
  spam, re-arm after unplug, raising the limit mid-charge, off, garbage
  value) plus a live run of the real loop where the tick caught a plug-in
  with no uevent. Not tested with the real charger cable.

## v1.9.0-nightly -- 2026-09-19

Everything from here down to `v1.8.0` below, on `development` (Nightly
channel) only -- not merged to `main`/Stable yet. MINOR bump: new
capabilities, no bug-fix-only content -- tmux now always lands in a named
`main` session, the tmux command prompt is a centered floating box, tmux
notifications go through mako, and the tmux bar/prompt got a new minimal
palette (Rose Dusty). See the 2026-09-19 entry just below.

## 2026-09-19 (tmux: named main session, floating cmdline, mako notifications, minimal transparent bar)

- **Always the `main` session.** Bare `tmux` (zsh function in `.zshrc`)
  runs `tmux new-session -A -s main`; explicit subcommands pass through.
  kitty's `shell` is `tmux new-session -A -s main`, so every new terminal
  window attaches to (or creates) `main` instead of numbered sessions.
- **kitty:** removed the commented-out `background #2A2622` line and its
  long explanation -- kitty stays on its default black.
- **Notifications through mako, not the status line.** `prefix r` reload
  and background-window bells now `notify-send` (mako) instead of tmux's
  yellow message line / bar highlight (`alert-bell` hook,
  `window-status-{bell,activity}-style default`). tmux-resurrect's own
  manual save/restore messages still use tmux's message line -- they're
  hardcoded inside the plugin (outside this repo), so left alone.
- **Floating command prompt.** `prefix :` opens a centered popup
  (`.tmux/scripts/cmd_prompt.sh`, an fzf input in a rounded "Cmdline" box)
  instead of the bottom-line prompt; errors go to mako.
- **New palette, transparent bar.** Built two swatchbook pages under
  `tmux/palettes/` (bright `index.html`, minimal `index2.html`, with the
  generators `gen2.js`/`gen3.js` that enforce a minimum colour distance
  between capsules and WCAG text contrast). Picked #40 "Rose Dusty": session
  `#D095A4`, active window `#D4B25C`, inactive `#9A9FAA`, docker `#6C8EBF`,
  date `#9ED1A6`, time `#C282CE`. The bar has no background anymore
  (`@surface = default`) -- only the capsules are drawn. The zsh prompt
  (`.p10k.zsh` dir + success `>`) uses the same session colour.
- Known follow-up: waybar workspace indicator / sway focused border are
  still `#F38BA8`, close to but not the same as `#D095A4`.

## v1.8.1-nightly -- 2026-09-16

Everything from here down to `v1.8.0` above, on `development` (Nightly
channel) only -- not merged to `main`/Stable yet. PATCH bump: two real
bug fixes, no new features -- lid-close was silently hibernating instead
of suspending (a manual `logind.conf.d` override, not something
`install.sh` had written) and hibernate resume was corrupting the
`amdgpu` firmware reload badly enough to force a hard power-cycle to
recover from a black screen; separately, caffeine mode being left on
had been silently disabling the lock-before-sleep security hook for two
days, since it stopped the whole `swayidle.service` that hook lived in.
See `docs/ARCHITECTURE.md`'s "Lid-close, suspend vs hibernate" and
"Caffeine mode was silently disabling the lock-before-sleep security
hook" sections for both incidents in full, including a still-open,
unreproduced-since black-screen glitch noted as a known issue rather
than papered over.

## 2026-09-16 (lid-close: hibernate removed entirely, suspend-only; lock-before-sleep no longer tied to caffeine mode)

Two related incidents from the same debugging session, both walked
through end-to-end live rather than guessed at from a single log line
-- full blow-by-blow (exact `journalctl` output, the delay-lock-timeout
wrinkle, the still-open black-screen glitch) in
`docs/ARCHITECTURE.md`.

**Hibernate removed, suspend-only.** Lid-close was configured to
hibernate via a manual `/etc/systemd/logind.conf.d/10-lid-hibernate.conf`
override, not anything this repo had written. Hibernate resume on this
machine's Ryzen 3250U/Vega APU corrupts the `amdgpu` firmware reload
(`RLC_RESTORE_LIST_*` ucode fails to load, then the GPU reset it
triggers fails too) -- confirmed from `journalctl -b -1`: the rest of
the OS came back fine, only the display pipeline was dead, matching
"lid+Enter does nothing, screen stays black" exactly. Confirmed this
hardware genuinely supports proper deep suspend before relying on it
(`/sys/power/mem_sleep` -> `s2idle [deep]`) rather than assuming.
Removed the override, masked every hibernate-capable systemd unit so
nothing can reach it again, and added the same to `install.sh` so a
fresh install never has the bug in the first place. Verified across
several real lid close/open cycles afterward: clean
`PM: suspend entry (deep)`/`PM: suspend exit` pairs, ~1 second resume
instead of hibernate's ~3.5-minute image restore.

**Lock-before-sleep decoupled from caffeine mode.** Closed and reopened
the lid post-fix and the system suspended/resumed correctly but never
locked. Root cause: `~/.local/state/caffeine/enabled` had been stuck on
for two days, and `swayidle-startup.sh` stops `swayidle.service`
entirely whenever that marker exists -- which took the `before-sleep
'swaylock ...'` hook down with it, since it lived in the same service's
idle config. That's a real design gap, not just the stale flag: "don't
auto-lock/dim/suspend while I'm using this" and "lock before the lid
physically closes" are different triggers that never should have
shared one on/off switch. Split `before-sleep` out into its own file
(`sway/idle/lock-on-sleep`) and its own always-on systemd user service
(`swaylock-on-sleep.service`, added to `install.sh`'s enable list) that
caffeine mode never touches. Lid-close now locks every time regardless
of caffeine state; idle-timeout dim/lock/suspend still respects
caffeine exactly as before.

**Known, unresolved:** one lid close/open (which had also hit a
5-second delay-lock inhibitor timeout from closing/reopening too fast)
showed the lock screen render correctly, then go black for a few
seconds while typing the password, with zero corresponding log entry
anywhere -- no new suspend, no crash, no coredump. Re-tested live under
`journalctl -f` afterward with no repeat. Left open rather than guessed
at, since there's nothing in the logs yet to actually fix.

## v1.8.0 -- 2026-09-15

Cut from `development` to `main`/Stable per `docs/VERSIONING.md`. Everything
since `v1.7.0`: MINOR bump for the battery charge-limit reminder (a real new
capability -- click the waybar battery icon, choose a target %, get a
notification nudge to unplug once you cross it), alongside the docs site's
channel-toggle fixes (a thumb-position double-offset bug, the inactive tab
having no visible shape, cramped caption spacing).

Full stability sweep run against `development`'s tip before this cut, not
just the new commits: `bash -n`/`py_compile` across every script in the
repo, `sway -C`, `systemd-analyze verify` on every unit (one pre-existing,
unrelated failure noted and left alone -- `tmux.service`'s `Documentation=
man:tmux(1)` can't resolve because `man` itself isn't installed on this
machine; the file is byte-identical to what already shipped in `v1.7.0`
and the unit isn't part of `install.sh`'s enable list at all), a clean
`tmux`/headless-`nvim` config load, and live `systemctl --user status` on
every service `install.sh` actually enables -- zero failed units system-
wide. The battery-limit feature specifically was confirmed working through
real use, not just automated checks: `makoctl history -j` shows an actual
"Battery reminder set to 70%" notification from genuinely clicking the
waybar icon and picking a value, not a scripted test.

## 2026-09-15 (battery charge-limit reminder -- software nudge only, real hardware not touched)

Asked directly for a waybar battery-icon click to offer a battery
charge-limit picker, suggesting 70% as a safe default, "so they have a
better battery life". Checked whether this laptop (Acer Aspire A315-23)
can actually enforce a hardware charge limit before writing any code,
rather than assuming a `charge_control_end_threshold`-style sysfs knob
exists the way it does on many ThinkPads/Framework machines:

**It can't, safely.** `/sys/class/power_supply/BAT1/` has no
`charge_control_end_threshold` at all -- confirmed directly on this
machine, the firmware doesn't expose one to Linux. The only real
workaround is a community out-of-tree kernel module,
[`acer-wmi-battery`](https://github.com/frederik-h/acer-wmi-battery),
and it's a worse fit than what was asked for either way: a fixed 80%
on/off toggle, not a selectable range, manual `insmod` (no DKMS), and
its own `MODELS.md` lists several other Aspire A315 variants as
confirmed working/not-working -- **A315-23 is in neither list, tested
by no one**. More importantly: searching Acer's own Community forum
turned up another A315-23 owner whose laptop wouldn't boot with the
charger plugged in (crashed in BIOS) after enabling the *exact same
feature in Acer's own official Windows software* (Care Center) -- not
a third-party Linux tool, Acer's own first-party implementation, on
this same model. That's a strong signal this model's EC handling of
charge-limit mode is unreliable at the firmware level, independent of
OS. Flagged this to get a real decision rather than either silently
building a fake control or silently doing nothing: went with a
software-only reminder, no EC/firmware calls of any kind.

**What actually shipped**: `battery-limit-picker.py` (wofi popup on
the waybar battery module's `on-click`, matching `docker-picker.py`'s/
the other pickers' exact style -- Sky for selectable options, Red for
Off, Green for whatever's currently set) writes a plain percentage (or
`off`) to `~/.local/state/battery-limit/threshold`, the same
`~/.local/state/<feature>/` convention `caffeine-toggle.sh`/
`notification-mode.sh` already use. `battery-limit-watch.sh` is the
exact same `udevadm monitor --udev --subsystem-match=power_supply`
pattern `battery-warning-dismiss.service` already runs in production
(not a polling loop) -- reacts to real `BAT1`/`ACAD` change uevents,
fires one `notify-send` nudge the first time capacity crosses the
saved threshold while actually charging, and clears its own
`.notified` flag on unplug (or if capacity drops back below the
threshold) so the next real charge session nudges again instead of
staying silent forever after the first nudge. New
`battery-limit-watch.service` (`systemd/.config/systemd/user/`), added
to `install.sh`'s enable list alongside `battery-warning-dismiss.service`.

Verified live, not just read: `battery-limit-picker.py`'s actual
`set_limit()` was exercised directly (not just the wofi menu shell) --
confirmed via `makoctl history -j` that both real notifications fired
with the right icon/text ("Battery reminder set to 70%" and "Battery
reminder off"), and that the state file's contents matched exactly.
The watcher's threshold/dedup branching was verified against five
real scenarios (crossed for the first time, crossed again with the
flag already set, dropped back below, unplugged, reminder disabled) --
all five behaved exactly as designed. The service itself was started
live on this real machine (currently discharging, `ACAD/online` = 0):
confirmed it correctly stays silent and creates no notified-flag in
that real state, which is the one live end-to-end negative-path check
actually available without AC connected in this session -- the
positive (AC-plugged, crosses threshold) path was verified through the
branching test above rather than a live charger connection.

## 2026-09-15 (docs site: channel toggle -- real segmented control, thumb-alignment bug, spacing)

Follow-up to the toggle shipped in `v1.7.0` itself, after actually looking
at it live: a screenshot of the deployed page showed the Stable/Nightly
buttons rendering as plain default system buttons -- light fill, black
border, no rounded pill -- not the styled segmented control the CSS
described at all. Root cause: `.channel-btn` never set `appearance:
none`/`-webkit-appearance: none`, so Chromium on this Linux/GTK setup kept
painting its own native button bezel regardless of `border: none` --
setting `border` doesn't fully detach a `<button>` from its native widget
rendering path by itself. Confirmed fixed against the real deployed page,
not just reasoned about.

While actually looking at it, three more real issues, each confirmed
against the live page before and after:

**Inactive tab had no shape at all** -- `border: none` plus
`background: transparent` meant the non-active tab was just floating
text next to an actual button, not two visually equal controls. Both
tabs now get the same `border: 1px solid var(--surface0)` and a faint
background at rest; only the *color* of that border/fill changes
between active/inactive (the active one fades to transparent since
the sliding `.channel-thumb` underneath already supplies the mauve
fill), so shape/size stay identical regardless of which tab is
selected.

**Thumb double-counted the container padding** -- `.channel-thumb` had
`left: 0.3rem` in CSS *and* `assets/channel.js` added
`translateX(btn.offsetLeft)` on top of it, but `offsetLeft` already
measures from the container's padding edge and so already includes
that same 0.3rem. Net effect: the thumb landed ~0.3rem further right
than the real button in both states -- overlapping into Nightly's
space when Stable (the smaller offsetLeft) was active, and leaving a
matching gap before Nightly's own left edge when Nightly was active.
Exactly the asymmetric behavior it visibly showed. Fixed by dropping
the CSS `left` to `0` and letting the JS-measured `offsetLeft` be the
single source of truth for horizontal position.

**Caption glued to the code block above it** -- `.channel-desc` had a
leftover `margin: -0.5rem 0 1.5rem` (negative top margin) pulling it up
against `.install-snippet`'s bottom border with no visible gap. Changed
to a positive `0.85rem` top margin.

Also widened the gap between the two tabs themselves (`0.35rem` ->
`0.65rem`) for clearer separation now that both read as real, equally-
weighted buttons instead of one pill next to bare text.

Both install commands re-verified against what's actually live: the
`raw.githubusercontent.com/.../main/install.sh` URL both buttons point
to returns 200 and matches this repo's own `main` `install.sh` byte for
byte, and its `stable`/`nightly` `$1` case statement (case-insensitive)
maps to `main`/`development` exactly as the toggle's two commands
assume.

## v1.7.0 -- 2026-09-15

Cut from `development` to `main`/Stable per `docs/VERSIONING.md`. Everything
from here down to `v1.6.3` -- the full `v1.7.0-nightly` scope (battery-
warning-dismiss/lid-timeout-poweroff, the notification glass-effect rework,
the caffeine keybind, the GitHub update-checker with its Stable/Nightly
`install.sh` prompt) plus everything `development` picked up afterward:
the icon theme switch to candy-icons, the tmux status bar rebuilt as real
filled pills with a measured-contrast color pass, the Terracotta Clay
theme unification across tmux/kitty/p10k, the full nvim MERN/DevOps/GenAI
LazyVim rework with a real Catppuccin transparency fix, and several docs-
site layout fixes. Live-tested before the cut: every shell script (`bash
-n`) and Python script (`py_compile`) in the repo, `sway -C` config check,
`systemd-analyze verify` plus live `active`/`success` status on the new
`battery-warning-dismiss.service` and `update-check.service` units, and a
clean `tmux`/headless-`nvim` config load -- no failures.

## 2026-09-15 (tmux: status bar filled in -- real pills, design/color-psychology pass)

Asked directly to put real background color behind each tmux status module
and make the bar more aesthetic, with actual design/color-psychology
thinking behind it, not just recoloring text on the transparent bar the
way every tmux pass before this one had.

**Why it was "hollow" and not just unfilled**: the separator glyphs
(`@sep_left`/`@sep_right`) were U+E0B7/U+E0B5, the Powerline Extra
Symbols "half circle, THIN/outline" pair -- literally an outline ring
shape. Setting `bg=` on the content between two outline rings was never
going to look like a filled pill regardless of what color went there;
the caps themselves had to change. Swapped to U+E0B6/U+E0B4 (the
"THICK/filled" pair, same left/right orientation) -- confirmed both
exist in this terminal's actual font (JetBrainsMono Nerd Font,
`kitty/.config/kitty/kitty.conf`) via a charset-coverage check first,
same discipline as every other glyph fix in this repo. A filled
half-circle cap plus a matching solid fill in between now reads as one
continuous rounded pill.

**The fill**: each module's content gets `bg=<role color>,fg=#1E1E2E`
(Catppuccin Mocha's own Base -- this repo's established dark-ink-on-a-
filled-pill convention from an earlier tmux redesign, revived here), the
caps stay `fg=<role color>` on the default/transparent bg so they taper
the ends instead of squaring them off, and an explicit `bg=default`
right after each right cap resets the fill before the inter-module gap
-- without it the trailing space would have inherited the fill color
too. Contrast checked, not assumed: computed WCAG relative-luminance
contrast for `#1E1E2E` against all six fills -- lowest (Violet) 6.03:1,
highest (Amber) 9.83:1, every one clears the 4.5:1 AA minimum with real
margin, most clear the stricter 7:1 AAA bar.

**Color psychology pass on the existing six-hue Tailwind-400 palette**
(re-examined for role-fit, not re-picked from scratch): Blue for session
reads as identity/stability; Violet for the active window signals
focus/importance without tipping into an alarm color; Emerald for
inactive windows is the calmest hue in the set, fitting "not where your
attention is right now"; Amber for docker borrows the universal
machinery/infrastructure-alert association (the same reason hazard
lighting defaults to amber); Rose for the date is warm and human,
distinct from the "system status" hues around it; Fuchsia for time is
deliberately the most visually assertive hue, since it's also the module
glanced at most often. All six stay at Tailwind's "400" weight -- one
consistent lightness/chroma step so they read as one family, and bright
enough to hold the contrast numbers above on a solid fill rather than
just glow acceptably as text-only color the way the previous design used
them.

`tmux/.tmux/scripts/docker_status.sh`'s own comment updated to match --
still plain text with no embedded `#[fg=...]` escapes, the fill is
applied once, centrally, by the wrapping module in tmux.conf.

Verified live, not just parsed without error: `tmux source-file` reloaded
clean, then `grim`-captured a real screenshot of this exact session's own
status bar -- all three pill types (session, window-list, status-right)
render as solid rounded fills with dark, legible text, distinct from
each other and from the bar behind them.

## 2026-09-15 (icon theme: Papirus removed, replaced system-wide with candy-icons)

Asked directly to swap the icon theme for Candy, dark, and remove Papirus
entirely. Checked both real AUR candidates before picking one rather than
assuming "Candy" meant one specific package: `candy-icons-git`
(github.com/EliverLara/candy-icons, 16 AUR votes, the well-known one) and
`neo-candy-icons-git` (a smaller fork, 1 vote). Neither ships a genuine
`-Dark` variant the way Papirus shipped `Papirus-Dark`/`Papirus-Light` --
candy-icons is a single theme whose `index.theme` already sets
`FollowsColorScheme=true` and inherits `breeze-dark` first, i.e. its own
dark-compatible mode is just using it as-is. Confirmed with the user and
went with plain `candy-icons-git`, no Sweet-folders pairing.

**Packages**: `candy-icons-git` installed (needed sudo/a real TTY for the
`makepkg`/`pacman -U` step, handed back to the user to run directly since
this session can't answer an interactive sudo password prompt). Removed
both `papirus-icon-theme` and `papirus-folders-catppuccin-git` --
`papirus-folders`'s Catppuccin recoloring had written custom files
directly into `/usr/share/icons/Papirus/`, so pacman correctly refused to
delete that directory on removal (it no longer fully owned the contents);
cleaned up the orphaned directory by hand afterward. `packages/pacman.txt`
and `packages/aur.txt` updated to match.

**The real work was the ~15 scripts hardcoding absolute Papirus icon
paths** for `notify-send -i` (mako has no GTK-style theme resolution or
inheritance -- see `mako/.config/mako/config`'s own long-standing comment
on this -- so every one of these uses a real file path, not a theme
name). candy-icons turned out to have real coverage gaps Papirus didn't:
no `dialog-error`/`dialog-warning`/`dialog-information` icons anywhere in
the theme, no weather icons, no caffeine-cup icon, no `display-brightness`,
no `audio-input-microphone`, no `bluetooth-active` (all confirmed with
`find`, not assumed). Same discipline as every previous icon fix in this
repo: nothing swapped in blind.

- **`dialog-*`/weather icons**: no candy-icons equivalent exists at all,
  so these now fall back to `AdwaitaLegacy` (`adwaita-icon-theme-legacy`,
  already installed) -- the old full-color, non-symbolic Adwaita icon set,
  real PNG fills rather than modern Adwaita's symbolic-only
  `fill:currentColor` set (which would have reintroduced the exact
  near-invisible-on-dark-background bug this repo already fixed once for
  Papirus's own symbolic icons). Confirmed present at 48x48 before using
  any of them. Affects: `update-apply.sh`, `update-check.sh`,
  `music-search.py`, `keylock-toggle.sh`, `keybind-search.py`,
  `notification-history.py`, `fetch_wallpaper.sh`, `wf-recorder-toggle.sh`,
  `bluetooth-picker.py`, `docker-picker.py`, `screenshot.sh`,
  `lid-timeout-poweroff`, `theme-toggle.sh`'s light/dark notification icon.
- **Icons candy-icons does ship under the same name** (`docker-desktop`,
  `org.kde.plasma.clipboard`, `preferences-desktop-wallpaper`,
  `preferences-system-notifications`, `notification-disabled`, the four
  `audio-volume-*` tiers, `battery-caution-symbolic`) carried straight
  over, same names, just under `<theme>/status|apps|preferences/scalable/`
  instead of Papirus's fixed-size `48x48`/`32x32` dirs -- all confirmed
  `grep -c currentColor` is 0 before reuse, same as originally.
- **No real equivalent, swapped for the closest real concept** (matching
  this repo's own established pattern for exactly this situation):
  `display-brightness` → `preferences-desktop-display` (brightness_osd.sh);
  caffeine-cup → `preferences-desktop-screensaver` (caffeine-toggle.sh --
  the toggle's actual mechanism is stopping/starting swayidle, so this is
  a legitimate match, not arbitrary); `audio-input-microphone` →
  `microphone-sensitivity-high` (wf-recorder-toggle.sh); `bluetooth-active`
  → `network-bluetooth-activated` (bluetooth-picker.py).

**`mako/.config/mako/config`**: `icon-path` updated to
`candy-icons:AdwaitaLegacy:Adwaita` (was `Papirus-Dark:Papirus:Adwaita`),
comment rewritten to document candy-icons' actual gaps instead of
Papirus's near-empty `-Dark` variant.

**`install.sh`**: `dconf write .../icon-theme` now writes `candy-icons`.
The entire Papirus-folder-recoloring block (`sudo papirus-folders -C
cat-mocha-mauve --theme Papirus-Dark` / `cat-latte-mauve`/`Papirus-Light`)
removed outright -- candy-icons has no per-palette folder-color tool, and
without the `-Dark`/`-Light` split there's nothing left to recolor twice.

**`theme-toggle.sh`**: `apply_icon_theme` now writes `candy-icons` in both
the light and dark branches (was `Papirus-Dark`/`Papirus-Light`) -- still
goes through the same installed-check safety path, it just no longer
actually changes anything between the two, since one theme now covers
both palettes.

**`gtk/.config/gtk-{3,4}.0/settings.ini`**: `gtk-icon-theme-name` ->
`candy-icons`.

Applied live on this machine (`dconf`/`gsettings` already reflect
`candy-icons` from `install.sh`'s dconf write, re-run manually since this
wasn't a fresh install). `docs/ARCHITECTURE.md`'s icon-pack section
rewritten to describe the current candy-icons setup and point to this
entry for the migration; the file's other, older Papirus mentions
(the nwg-bar power-menu icon provenance, the original notification-icon
investigation) are left as accurate history of decisions made at the
time, not live configuration.

## 2026-09-14 (tmux: time module recolored, cyan to fuchsia)

Sixth same-day tmux revision. Asked to change the time color with no
target given -- rather than guess, offered three considered options
(fuchsia, a neutral white/silver, or teal) and let the choice be made
directly. Fuchsia-400 (`#E879F9`) picked.

Cyan sat only ~28 degrees from session's Blue on the hue wheel -- close
enough to read as nearly the same color at a glance in a small font.
Fuchsia is the one hue in the current six-color set that doesn't neighbor
anything else already in use (Blue/Violet/Emerald/Amber/Rose each keep
their own lane), so it reads as a genuinely distinct signal rather than a
near-repeat of session's color.

Verified live in the actual tmux tab.

## 2026-09-14 (tmux: icons throughout, tighter date format -- fifth same-day pass)

Asked directly to bring more design sense to the bar rather than tweak
another color. The actual gap: session and docker were the only modules
with an icon at all -- date and time were bare text, which read as
unfinished/inconsistent next to everything else, no matter how good the
colors were.

**Added a calendar icon to date, a clock icon to time** -- confirmed both
actually render in this exact font *before* using them (rendered
candidates at 60pt in a real kitty window first): `F133` (calendar) and
`F017` (clock-o) both render cleanly; `F64F` (fa-window-restore, considered
for the window list) came back as an empty box in this font and was
dropped rather than shipped unchecked. Same icon-then-double-space
convention every other icon-bearing module here already uses.

**Date trimmed from `%A %B %d` to `%a %b %d`** (`Mon Sep 14` instead of
`Monday September 14`) -- the fully spelled-out weekday+month was the
single widest, heaviest module in the whole bar, sitting right next to a
compact `%I:%M %p` time; same information, abbreviated, now actually
balances against its neighbor instead of visually dominating it.

Verified live in the actual tmux tab.

## 2026-09-14 (tmux: Tailwind-400 palette, one considered shift instead of six ad-hoc hues)

Fourth same-day tmux revision, asked directly to make the color choices
more aesthetic. The six colors so far (session Blue, active-window Purple,
inactive-window Green, docker Amber, date Rose, time Cyan) were each
individually pulled from Tailwind's exact hex spec at its "500" weight --
never actually chosen as one family. Two concrete problems with that:
inconsistent luminance made some read duller than others next to each
other, and the two warm hues (Amber, Rose) sit directly on this desktop's
own warm-orange wallpaper, hurting their contrast specifically here (a cool
palette holds up against a warm background; warm-on-warm doesn't).

**Shifted the whole set to Tailwind's "400" weight uniformly** rather than
re-picking hues ad hoc: blue-400 `#60A5FA`, violet-400 `#A78BFA`,
emerald-400 `#34D399`, amber-400 `#FBBF24`, rose-400 `#FB7185`, cyan-400
`#22D3EE`. Same hue identity per role as before, only the shade moved --
one deliberate lightness/chroma step applied consistently is the same
principle Catppuccin's own accent colors use internally (one shared
formula generating the whole set, not independently chosen swatches), and
400 specifically reads as a genuine glow against a dark/transparent
background rather than the flatter "brand logo" register 500 is designed
for.

Verified live in the actual tmux tab, not assumed from the hex values
alone -- screenshotted the reloaded bar directly.

## 2026-09-14 (tmux: dropped the per-module fill, active window back to text-only)

Third same-day tmux revision. Two direct asks, both applied:

**Removed the `#11111b` per-module background entirely** -- reported as
not looking good. Every module (session, windows, docker, date, time) and
the bar itself are `bg=default` again, so colored corners + text sit
straight on the real terminal background (wallpaper through kitty's own
opacity) rather than each having its own dark fill.

**Active window: Purple text, not a filled Purple pill.** The previous
pass gave the active window a solid background specifically to mirror
waybar's `.focused` workspace treatment -- asked directly to undo that:
active and inactive windows now use the *exact same* hollow-cap style,
distinguished only by color (Purple active, Green inactive), not by a
different visual treatment.

**Declined, with reasoning given rather than attempted anyway**: a full
top+bottom box border around each pill, not just the left/right rounded
corners. tmux's status bar is fundamentally one character row (or a few
independent rows via `status-format[n]`, each evaluated as its own
separate format string with no shared layout grid across rows) -- there's
no mechanism for a "bottom border" row to know where a pill above it
starts and ends, and every module here is dynamically sized (date text
changes length by day name, docker's count changes digit-width, session
name is arbitrary). A hand-aligned box-drawing attempt would only stay
lined up until the next time any of that content changed width, then
silently drift out of alignment -- the honest answer was to explain the
constraint rather than ship something that looks right once and breaks on
its own the next day.

Verified live in the actual tmux tab (not the Claude Code CLI's own
separate kitty tab, a mistake caught earlier the same day) with two real
windows open so both active and inactive states were visible together.

## 2026-09-14 (tmux: per-module black pills, waybar's own real pattern this time)

Second same-day tmux revision, flagged directly as more important than the
last pass ("this something serios"): the previous "hollow neon" design
filled the *entire bar row* with one solid slate color
(`status-style bg=#0F172A`), which isn't how waybar (the thing being
referenced) actually works at all -- checked its own CSS again rather than
assumed: `window#waybar { background-color: transparent; }`, with each
individual `#module` carrying its own `background-color` and `margin`,
producing floating pills with real gaps between them, not one continuous
colored stripe.

**`status-style` back to `bg=default`** (transparent) -- the bar itself is
invisible again, same as waybar's own outer window. **Every module now
wraps its own content in `bg=#11111b`** (waybar's real "Deep Midnight" hex,
`rgba(17,17,27,0.92)` in `style.css`, reused directly rather than the
previous pass's `#0F172A` guess) and explicitly switches back to
`bg=default` right after its closing cap, so the space between modules
shows real wallpaper through, matching waybar's margin gaps.

**Windows now follow waybar's actual `sway/workspaces` pattern**, not just
its colors: every workspace there shares one dim resting style except
`.focused`, which alone gets visually distinct treatment. Asked directly
for the same split -- inactive windows keep the hollow-outline-on-black
pill (Green text+corners), but the **active window gets a solid, filled
Purple pill** (`#8B5CF6`, dark `#11111b` text) using the filled half-circle
caps (E0B6/E0B4) instead of the hollow pair, so it visually pops out of the
shared resting state rather than just being a brighter version of it.

Verified with two real windows open in the actual live session (not
assumed from a single-window session where active/inactive can't both be
seen at once) -- screenshotted both states side by side in the correct
kitty tab.

## 2026-09-14 (tmux: hollow-pill status bar to an exact spec, replacing the earlier restyle)

The prior same-day tmux restyle (solid pills, bookend outline only on the
session/time ends) missed the actual ask entirely -- given an exact,
complete design spec instead (deep slate base `#0F172A`, every module
"transparent" to it with a 1px border whose color matches its text exactly,
Nerd Font hollow half-circles standing in for CSS borders since tmux can't
draw those) and asked directly why the middle modules still had rounded
solid fills. Rebuilt the whole status bar against the spec instead of
patching the previous pass.

**Couldn't read the spec's own separator characters** -- private-use Nerd
Font glyphs the user typed came through as invisible in the text itself
(the same issue hit mid-session on `catppuccin.lua`'s pre-existing icon).
Rendered the full U+E0B0-E0C1 powerline-extra range at 72pt in a real kitty
window and looked directly rather than guessing from memory: confirmed
E0B7 is the hollow LEFT half circle, E0B5 the hollow RIGHT half circle
(E0B6/E0B4 are their filled counterparts -- what the old design already
used for solid caps).

**Every module now shares one background** (`status-style bg=#0F172A`) and
never switches `bg=` again anywhere in `status-left`/`window-status-format`/
`status-right` -- the old design's per-module `bg=` swaps are gone
entirely, since a uniform base is what makes the hollow-outline illusion
read as one consistent bar instead of six separate colored blocks.

**`docker_status.sh` no longer embeds its own colors.** Its old
`#[fg=#2496ED]`/dark-text escapes were tuned for sitting on a light solid
fill; under a uniform single-hue-per-module design they'd fight the
wrapping Amber Gold instead of matching it. Icon (still the real docker
whale, not a coffee cup -- reverted a wrong guess earlier the same day)
and the real running-container count are untouched, only the hardcoded
color codes were removed so the surrounding tmux.conf module's one color
applies to the whole segment.

**Exact hex colors from the spec, not Catppuccin equivalents**: session
Sapphire `#3B82F6`, active window Emerald `#10B981`, inactive window
Amethyst `#8B5CF6`, docker Amber `#F59E0B`, date Ruby `#F43F5E`, time Cyan
`#06B6D4` -- a deliberately different palette from the rest of this desktop,
used as given rather than mapped onto Mocha's nearest accents.

Verified against the actual live session, not just re-read after editing --
first screenshotted the wrong kitty tab entirely (this Claude Code session
runs in its own tab, tab 1 is the real "tmux" one) before catching it via
`kitty @ ls` and switching focus there for real. One known, unavoidable
side effect flagged rather than hidden: kitty's `background_opacity 0.85`
applies uniformly to every pixel it renders, so `#0F172A` reads with a
faint wallpaper tint blended in rather than as a literally flat, fully
opaque slate -- same real constraint every other "glass" surface on this
desktop already lives with.

## 2026-09-14 (tmux: restyled the status bar against a mockup, cross-checked with waybar)

Shown a Gemini-generated mockup of a rounded-pill status bar and asked to
match it. Turned out to be closer to home than it first looked: this
tmux.conf already used the exact same rounded-powerline-cap technique
(`@sep_left`/`@sep_right`, U+E0B6/U+E0B4) with Catppuccin Mocha colors --
this was a restyle of existing `status-left`/`window-status-format`/
`status-right` format strings, not new infrastructure. Also turned out the
mockup's own layout (session pill, window list, a docker-ish icon pill,
date, time) was modeled on this exact bar to begin with -- every screenshot
taken all session already had it visible at the top of the terminal pane,
just not identified as tmux's own status bar until this task's live check
(`tmux list-clients`) confirmed it directly instead of assuming.

**Session pill** (`status-left`) -- switched from a solid Mauve fill to an
outline/"bookend" treatment (`bg=default` throughout, only the caps and
text-adjacent color stay Mauve), matching the mockup's first and last pills
both reading as recessed rather than a bright block -- same glass language
already used by kitty/mako elsewhere, not a new visual idea. Pre-existing
icon (U+F489) left untouched.

**Inactive windows** (`window-status-format`) -- flat gray (`#45475a`) to
Lavender (`#b4befe`); read as "disabled" rather than "not focused right
now". Active windows unchanged (Green) -- the active/inactive distinction
itself needs to survive a restyle, not just this pass's color choices.

**Docker pill** -- recolored Yellow to Peach only. Directly tried swapping
its icon to a coffee cup first (misread "the status bar... uses docker icon
only now the coffe icon" as an instruction rather than the user flagging
what had just changed) -- reverted immediately once corrected: icon and the
real running-container-count logic in `docker_status.sh` are back to
exactly what they were, this segment stays docker-and-only-docker.

**Date/time** -- date Peach to Maroon, time stays Blue but gets the same
outline treatment as the session pill. Maroon/Blue specifically (not picked
independently) to match waybar's own real per-purpose colors
(`waybar/.config/waybar/style.css`: "date is Maroon... Time is Blue") --
checked directly rather than assumed, so the two bars agree on what each
hue means instead of coincidentally clashing. Also checked waybar's actual
caffeine module (`caffeine-status.sh`) before touching anything: it's a
plain on/off icon with no counter, so the mockup's "x 0" wasn't a caffeine
convention to copy -- it's this repo's own existing docker segment's
"icon + x + count" format, confirming the peach pill was always the docker
segment, never a new caffeine module.

Verified live against the real, already-attached tmux session (not just
re-read after editing): `tmux source-file` reloaded clean, then a real
screenshot + a tight crop on the docker pill specifically confirmed the
whale icon and true `docker ps` count, not a leftover coffee glyph.

## 2026-09-14 (nvim: transparency bug #3 -- floating windows have their own separate toggle)

Reported directly again, with a screenshot: the file explorer sidebar still
showed a solid box after the previous entry's fix, wallpaper visible
everywhere else. First checked what was actually rendering it rather than
guessing -- **neo-tree.nvim isn't even installed** (confirmed: no match in
`lazy-lock.json`, and grepping LazyVim's own `config/init.lua` shows
`explorer = { { name = "snacks", extra = "editor.snacks_explorer" } }` --
`Snacks.explorer()` is this LazyVim's actual default), so time wasn't spent
adding a `neotree` integration key that would have been a silent no-op.

Root cause: `transparent_background` only ever conditions `Normal`/`NormalNC`
(`catppuccin/groups/editor.lua`). Every floating-window surface --
`NormalFloat`, and anything that links to it -- is gated by a **separate**
option, `float.transparent` (`types.lua`: `CtpFloatOpts`), default `false`.
Snacks' own integration (`groups/integrations/snacks.lua`) links
`SnacksPicker` (what the explorer actually renders through) straight to
`NormalFloat` -- so the first fix never touched it. Added
`float = { transparent = true }` alongside `transparent_background` in
`lua/plugins/catppuccin.lua`. This one option covers every floating surface
at once, not just the file tree -- LSP hover/signature, noice popups,
which-key's popup, any picker.

(Also checked catppuccin's separate `kitty` option, a documented workaround
for a real kitty quirk (kovidgoyal/kitty#2917: kitty can make a cell
transparent if its color happens to exactly match kitty's own configured
background). Not enabled -- it addresses the opposite problem, something
unintentionally going see-through, and nothing here was exhibiting that.)

Verified live, not just headless: `nvim_get_hl(0, {name="NormalFloat"})`
now reports no `bg`, and a fresh kitty window with a real `Snacks.explorer()`
open shows the desktop wallpaper through the sidebar, matching the dashboard.
Also traced why a *different* already-open nvim window (a long-running
session on an unrelated project, started 16:53 -- before either transparency
fix existed) still looked solid in the screenshot: lazy.nvim resolves plugin
priority/config once at startup, so an already-running session can't pick up
a colorscheme/plugin-loading change without a restart. Not a bug, just a
stale process.

## 2026-09-14 (nvim: Catppuccin transparency actually root-caused -- two separate lazy.nvim bugs, not one)

Reported directly: "i want the theme to be transparent and its not" -- despite
`transparent_background = true` already being set (see the entry below) and
kitty already running `background_opacity 0.85`, `:hi Normal` kept showing a
solid `guibg=#1e1e2e`. Two independent bugs stacked, confirmed one at a time
by headless introspection rather than guessed at:

**Bug #1 -- `lazy = true` losing the merge.** LazyVim ships its own built-in
catppuccin spec (`lazyvim/plugins/colorscheme.lua`) with `lazy = true` and no
`transparent_background` option. That won over this repo's own spec (which
only had an *implied* default, not an explicit `lazy = false`), so this
file's `opts` never reached `setup()` at all -- confirmed by a temporary debug
write inside `config()` that never fired. Fixed with an explicit
`lazy = false` in `lua/plugins/catppuccin.lua`.

**Bug #2 -- priority ordering, found because fixing #1 alone changed nothing.**
Re-tested after the `lazy = false` fix: the spec now correctly resolved
(`lazy == false`, plugin shows loaded) but `:hi Normal` was *still* solid.
Traced it to `lazy.nvim` loading eager (`lazy = false`) plugins in descending
`priority` order: `LazyVim/LazyVim` itself declares
`priority = 10000` (`lazyvim/plugins/init.lua`), and its own `config()` is
what actually runs `vim.cmd.colorscheme(...)`. This repo's catppuccin spec
was still sitting at the default `priority = 1000` -- nine thousand levels
below -- so LazyVim's colorscheme command fired, sourced
`colors/catppuccin.lua` directly off the runtimepath, and hit catppuccin's own
bare-defaults fallback (`if not did_setup then M.setup() end`) before this
repo's real `setup(opts)` call ever ran. Fixed by raising this spec's
`priority` to `10001` -- one level above LazyVim's own -- so its `setup(opts)`
is guaranteed to run first regardless of how LazyVim orders its own core
specs in a future update. (Caught a self-inflicted duplicate `priority` key
from the edit itself via the editor's own Lua diagnostics before committing
-- Lua silently takes the last value for a duplicate table key, so it
happened to still work, but it was cleaned up rather than left in.)

Verified live, not just via spec introspection: headless
`nvim_get_hl(0, {name="Normal"})` now reports no `bg` at all (transparent)
instead of `#1e1e2e`, and a real kitty window opened afterward visually shows
the desktop wallpaper through the buffer -- the same glass look kitty/tmux/
rmpc already have.

## 2026-09-14 (nvim: full MERN/DevOps/GenAI LazyVim extras, real reproducible harpoon+dadbod, detailed icons)

Follow-up to the same day's earlier nvim entry -- asked directly for a
LazyVim setup built for "MERN + DevOps + GenAI + Next.js, and we're
going with turborepo" specifically, with harpoon and the dadbod trio
back (this time properly tracked, not ad-hoc installs), and more
detailed file icons. Read LazyVim's actual extras directory
(`~/.local/share/nvim/lazy/LazyVim/lua/lazyvim/plugins/extras/`)
directly rather than guessing extra names or what each one does, and
checked `lazyvim.json`'s own consumption code
(`lazyvim/config/init.lua`) to confirm the exact format it expects
(full `lazyvim.plugins.extras.*` module paths) before writing anything.

**16 extras enabled** in `lazyvim.json` (this is the *only* config file
that changed for this -- LazyVim extras are the entire mechanism, no
custom plugin specs needed):

- `lang.typescript` -- JS/TS/React/Next.js (vtsls by default) + real
  Node.js debugging (js-debug-adapter, launch/attach configs) bundled
  in, confirmed by reading the file directly.
- `lang.tailwind`, `lang.json`, `lang.yaml`, `lang.docker`,
  `lang.terraform`, `lang.markdown`, `lang.git` -- the rest of a
  MERN+Next.js+monorepo+DevOps file surface (package.json/tsconfig
  schemas, k8s/compose YAML, Dockerfiles, Terraform, docs, commit
  messages).
- `lang.sql` -- **this is what actually brings vim-dadbod/
  vim-dadbod-ui/vim-dadbod-completion back**, properly wired into
  blink.cmp (confirmed reading the file: it has a real blink.cmp
  integration block, not just nvim-cmp) rather than as three
  hand-rolled specs. MongoDB itself needs a real connection string this
  repo will never hold -- set `vim.g.dbs` in a project-local `.lazy.lua`
  file (LazyVim's own documented mechanism for this, see the extra's
  own doc comment), gitignored, same pattern this repo already uses for
  `~/.zshrc.local` and other real secrets.
- `formatting.prettier`, `linting.eslint` -- standard JS/TS tooling.
- `dap.core` -- the actual debugger UI/keybindings `lang.typescript`'s
  own DAP config depends on (marked `optional = true` in that file,
  confirmed it only activates once this is present).
- `editor.harpoon2` -- **the real, current LazyVim-maintained way harpoon
  comes back**, branch `harpoon2` (the modern rewrite, matching what was
  actually orphaned before, not the old v1).
- `util.rest` -- `kulala.nvim`, an in-editor HTTP/GraphQL client for
  hitting Express endpoints directly from a `.http` file, alongside
  Bruno rather than replacing it.
- `ai.claudecode` -- `coder/claudecode.nvim`, chosen specifically over
  the many other `ai.*` extras (copilot, codeium, avante, tabnine, …)
  because it's real in-editor integration with the actual tool already
  in daily use for this whole setup, not a guess at which AI assistant
  to wire up.
- `ui.treesitter-context` -- sticky enclosing-scope bar, genuinely
  useful for deeply-nested JSX/YAML, not just decorative.

**Also fixes "icons aren't detailed"**, without switching icon
providers (would have undone real work from the earlier entry --
`mini.icons` stays): several of the extras above ship their own
`mini.icons` overrides for exactly the files a JS/TS project has
constantly open. Confirmed directly, before and after enabling them:
`tsconfig.json` went from a generic settings glyph to its own dedicated
one; same for `package.json`, `.eslintrc.js`, `yarn.lock`, and others.

**`terraform` added to `packages/pacman.txt`** -- `lang.terraform`'s own
formatting/linting wiring shells out to the real `terraform` CLI (Mason
only manages `terraform-ls`, the LSP server, and `tflint`), which
wasn't installed on this machine. Not installed here yet either --
`packages/*.txt` are the reproducible manifest, actually running
`sudo pacman -S terraform` on this machine is a separate manual step,
same "flagged, not silently skipped" treatment this repo already gives
anything needing root.

Verified thoroughly, not just written and assumed correct: ran the
actual `:Lazy sync` + Mason installs for real (headless, backgrounded
across a couple of retries since several packages -- prettier,
eslint-lsp, terraform-ls, tflint, yaml-language-server -- needed more
than one wait window to finish downloading), then confirmed all 16
Mason-managed tools report `is_installed() == true` and every expected
plugin appears in `lazy-lock.json`. Startup time re-measured with
everything active: ~53-58ms across three runs -- essentially the same
as the *original* onedark-only baseline from before any of today's nvim
work (~59ms), despite now having the full language/DAP/formatting/
linting/AI stack instead of just a colorscheme. Opened a real `.tsx`
file in a fresh kitty window afterward and screenshotted it: rich,
correctly-scoped Catppuccin syntax highlighting on real JSX/TypeScript,
not just a solid-color placeholder.

## 2026-09-14 (nvim: jk-to-escape, real measured startup fix, Catppuccin to match the rest of the desktop)

Three changes, asked for together: a jk-escape insert-mode mapping, and
a look at LazyVim performance/aesthetics.

**`jk` -> `<Esc>` in insert mode** (`lua/config/keymaps.lua`) -- a plain
two-character `vim.keymap.set("i", "jk", "<Esc>", ...)`. Relies on
`timeoutlen` (confirmed live: 300ms, LazyVim's own default) to tell a
fast "jk" apart from typing "j" then pausing or continuing with
something else -- only the fast combo fires it.

**Colorscheme: onedark.nvim -> Catppuccin Mocha**, matching every other
themed app on this desktop (waybar, mako, wofi, kitty, tmux, rmpc, sway
borders, swaylock, GTK) -- nvim was the one thing left on an unrelated
palette. Not a cold install: `catppuccin` was already sitting in
`lazy-lock.json`, pulled in as a dependency of something else but never
actually activated -- confirmed on disk too
(`~/.local/share/nvim/lazy/catppuccin` already existed). Switched via
the standard LazyVim pattern (`opts.colorscheme` on the `LazyVim/LazyVim`
spec) instead of onedark's own ad-hoc `require("onedark").load()` call,
with real integrations enabled for what's actually installed (blink.cmp,
noice, which-key, treesitter, mini) rather than left to fall back to
each plugin's own default highlighting. `transparent_background = true`
to match kitty/tmux/rmpc's own real transparency elsewhere.

**Real, measured performance fix, not just a style swap**: `nvim
--startuptime` showed onedark's ad-hoc loading path (`setup()` then
`load()` in its own `config` function, not LazyVim's colorscheme
mechanism) costing ~6ms on its own -- sourcing its `colors/onedark.lua`
file alone was the single most expensive individual line in the whole
startup log after lazy.nvim's own bootstrap. Also removed
`lua/plugins/example.lua`, LazyVim's own inert starter-template file
(guarded by `if true then return {} end`, never actually loaded
anything) -- dead weight, not a real spec.

Running `:Lazy! clean` to remove the now-orphaned `onedark.nvim` also
swept up several other plugins that had no corresponding spec file
anywhere in this repo's history (`harpoon`, `vim-dadbod` +
`vim-dadbod-completion` + `vim-dadbod-ui`, `markdown-preview.nvim`,
`render-markdown.nvim`, `SchemaStore.nvim`) -- installed on disk from
some ad-hoc `:Lazy install` at some point, never actually part of the
tracked, reproducible config. Flagged directly rather than assumed
safe to lose silently: if any of these were genuinely still in daily
use, they're one `lua/plugins/*.lua` file away from being properly
tracked instead of living as untracked local state again.

Verified with real before/after numbers, not just theory: `nvim
--startuptime`, three runs each side, before averaging ~59ms, after
consistently 33-40ms -- confirmed the drop holds up, not a one-off
measurement. Then opened nvim in a real kitty window and screenshotted
it: Catppuccin Mocha renders correctly, lualine picked up the new
colorscheme automatically with no extra config needed.

## 2026-09-14 (docs site: hero no longer lets the next section peek in on a real 1080p screen)

Reported directly on a screenshot: the very top of "What's in it" (the
Features section heading) was visible peeking up at the bottom edge on
first load, not a clean single-screen hero. Root cause: `.hero-card`'s
own `72vh` min-height was the only thing sizing the hero, with no
accounting for the sticky nav (`.topnav-wrap`, `position: sticky` --
real space in normal flow, not pulled out of it) sitting above it, so
the hero's actual content had less room below it than a plain-`72vh`
assumption implied.

Fixed on `.hero` itself: `min-height: calc(100vh - 6rem)` (6rem is a
deliberately generous estimate of the real nav height, not an exact
measurement -- overshooting just centers the card with a little extra
top/bottom breathing room, undershooting is the actual bug, so the safe
direction to round is up) plus `display:flex; align-items:center` so
`.hero-card`'s own `72vh` floor centers within whatever space that
leaves, rather than needing the two numbers to match exactly. Verified
by serving the site locally and loading a fresh tab (no interaction
needed -- this is a first-load layout issue, reproducible on page load
alone): confirmed clean empty space below the card down to the actual
bottom edge, nothing from the next section visible.

## 2026-09-14 (docs site: Stable/Nightly channel toggle in the Install section)

Asked directly for the site itself to let a visitor pick Stable or
Nightly and hand them the matching command, rather than only offering
the one bare Stable command it had before. `index.html`'s Install
section now has a two-tab toggle (`assets/channel.js`, new file) above
the install snippet -- clicking either tab swaps the generated command
between `install.sh ... stable` and `install.sh ... nightly` (the `$1`
argument added earlier today specifically so the site never has to hand
someone a command that still stops to ask again after they already
chose here) and the one-line description underneath it. The existing
copy-to-clipboard button (`assets/copy.js`) needed no changes at all --
it already reads the code block's live text at click time, not
something cached at page load, so it keeps working correctly across
channel switches for free.

Each tab shows its own real current version, fetched live from GitHub's
tags API -- Stable is the highest plain `vX.Y.Z` tag (identical
comparison logic to the existing hero badge in `assets/version.js`);
Nightly is the highest `vX.Y.Z-nightly` tag specifically, matched by
its own explicit pattern so an unrelated tag can never get picked by
accident. Kept as a separate script rather than folded into
`version.js` -- that one has exactly one job (the single hero badge),
this one has a different one (two channels, two tag shapes), matching
this site's existing one-concern-per-file pattern. Also fixed a stale
`develop` mention in the Versioning doc-card's own description text
(missed in the earlier rename pass since this file lives outside
`docs/` and wasn't covered by that grep).

Verified by actually serving the site locally (`python3 -m http.server`
in the repo root) and loading it in Zen: confirmed the default Stable
state renders correctly and, more importantly, that both version
badges resolve live and correctly -- v1.6.3 for Stable, v1.7.0-nightly
for Nightly -- proving the fetch-and-regex-match logic genuinely works
against the real GitHub API and the real tags just pushed today, not
just that it reads correctly. Couldn't get a reliable simulated mouse
click on the Nightly tab itself to land correctly in this sandboxed
session (input-simulation coordinates kept missing their target and at
one point hit the wrong window entirely) -- not pursued further once
that became clear, rather than risking more stray input on a live
desktop session chasing it. Not a gap in the toggle's own logic though:
`setChannel()` is one shared function, and its "stable" call path (exact
same code the "nightly" branch would run, just a different key into the
same two lookup objects) is exactly what page load already exercises
and the screenshots above confirm working.

## v1.7.0-nightly -- 2026-09-14

Everything from here down to `v1.6.3` above, on `development` (Nightly
channel) only -- not merged to `main`/Stable yet. MINOR bump: several
genuinely new features, not just fixes -- the battery-warning-dismiss/
lid-timeout-poweroff pair, the whole notification glass-effect rework,
a caffeine keybind, the GitHub update-checker itself (new nwg-bar
prompt, new systemd service, new scripts), and the Stable/Nightly
channel choice in `install.sh` -- alongside real bug fixes (the
duplicate-binding config error, several margin/blur rendering bugs, two
stale-doc corrections). `-nightly` rather than a plain `v1.7.0` tag:
this marks where `development` currently stands, not a cut, tagged
release -- see `docs/VERSIONING.md`'s "Update channels" section for why
the two branches version separately now.

## 2026-09-14 (`develop` renamed to `development`; install.sh asks Stable or Nightly)

Two related changes to the branch model itself, on top of yesterday's
update-checker feature:

**`develop` renamed to `development`, both locally and on GitHub** --
via GitHub's own branch-rename API (`gh api -X POST .../branches/develop/rename`),
not a manual delete-and-recreate: preserves the branch's real identity
(the two historical PRs against it, both already closed/merged, still
resolve correctly) rather than just faking the same result with a new
ref at the same commit. Confirmed no branch protection and no open PRs
first, and confirmed GitHub Pages builds from `main` (untouched by this
either way), before touching anything. Local side: `git branch -m
develop development`, then `git fetch origin --prune` cleanly removed
the now-dangling `origin/develop` remote-tracking ref and picked up
`origin/development`, then explicitly re-pointed the local branch's
upstream (`git branch -u origin/development development`) rather than
assuming the rename alone carried it over. Verified end to end: fresh
test clones of both `main` and `development` by name against the real
remote, confirmed each correctly tracks its own `origin/<branch>`.

**`install.sh` now asks Stable or Nightly at first install, Stable
default** -- previously always cloned whatever GitHub's default branch
was (`main`) with no choice offered at all. Only asked once, at first
clone (not on idempotent re-runs, where the branch is already decided).
Reads from `/dev/tty` explicitly rather than plain stdin: the documented
install command is `bash <(curl -fsSL ...)` (process substitution, real
terminal stdin already), but this way it still prompts correctly even
for `curl ... | bash` instead (stdin genuinely replaced), and falls
through cleanly to the Stable default rather than hanging if no
controlling terminal exists at all (fully non-interactive/CI-style
invocation) -- confirmed this exact fallback path directly, not assumed:
`/dev/tty` doesn't exist in this sandboxed environment either, and the
prompt correctly defaulted to Stable rather than erroring out.

No separate channel-preference file anywhere -- `scripts/.local/bin/
update-check.sh` (yesterday's entry) already derived everything from
whatever's actually checked out, so it needed only a small addition:
show "Stable"/"Nightly" in its notification instead of the raw branch
name (`main` -> Stable, `development` -> Nightly), derived the same way,
not read from anywhere new. The branch on disk already *is* the
persisted choice; see `docs/VERSIONING.md`'s new "Update channels"
section for the full picture.

`docs/VERSIONING.md` and `docs/ARCHITECTURE.md` updated throughout to
say `development` instead of `develop` -- CHANGELOG.md's own existing
historical entries that mention `develop` by name are deliberately left
exactly as they were: they're narrating what was actually true at the
time, not describing current reality, the same reasoning every other
entry here has always followed for not rewriting history.

## 2026-09-14 (new feature: check GitHub for updates on every boot, ask before applying)

Asked directly: check for updates automatically on every boot, and if
any are found, ask permission before applying rather than silently
auto-updating. Built entirely on tools already installed -- no new
package for this:

- `systemd/.config/systemd/user/update-check.service` -- `Type=oneshot`,
  `WantedBy=default.target`, runs once per login (not a sway
  `exec_always`, which would re-fire on every `swaymsg reload` instead
  of once per boot). Waits on `network-online.target` first so an early
  fetch attempt doesn't look identically "offline" and skip silently.
- `scripts/.local/bin/update-check.sh` -- fetches, compares `HEAD`
  against `@{u}` (whichever branch is actually checked out, not a
  hardcoded one), and if behind, fires a notification with the real
  commit count and latest subject line, then opens the prompt below.
  Both `fetch` and the apply script's `pull` are pinned to
  `ssh -o BatchMode=yes -o ConnectTimeout=8` -- this runs headless at
  login with no TTY, so an SSH agent that isn't up yet must fail fast
  rather than hang the whole check on a passphrase prompt nothing will
  ever answer (confirmed the real auth path, gpg-agent's SSH support,
  already works fine non-interactively -- this is a safety net, not
  routinely needed).
- `nwg-bar/.config/nwg-bar/update-bar.json` +
  `update-bar-style.css` -- reused `nwg-bar` (already installed for the
  power menu) rather than inventing a new mechanism for the actual
  Update Now/Later prompt: same glass-card recipe, Green/Overlay0
  accents instead of the power menu's five-color severity scale since
  neither action here is destructive. Two new Lucide icons
  (`download`/`clock`) added to match the power menu's existing icon
  set exactly -- same source, same stroke weight, same hardcoded
  `#CDD6F4` (see `nwg-bar/.config/nwg-bar/icons/README.md`).
- `scripts/.local/bin/update-apply.sh` -- only what "Update Now"
  actually runs. `git pull --ff-only` (refuses and notifies on any real
  conflict or divergence, never merges/rebases on your behalf), then
  `stow -R` over the same package list `install.sh` itself discovers,
  then reloads whatever can hot-reload (`swaymsg reload`, `makoctl
  reload`, `systemctl --user daemon-reload`). Deliberately does not
  guess which systemd services to restart afterward -- the success
  notification says a re-login/reboot may be needed for any unit-file
  changes to fully apply, rather than risking bouncing something
  disruptive automatically.

Also closed two real gaps found while wiring this in: `install.sh`'s
"Enabling user services" line was missing both this new service and
`battery-warning-dismiss.service` (from an earlier entry this session --
written and already running live, but never actually added to the
fresh-install enable list). Both added.

Verified without ever touching the real `~/dotfiles` checkout's git
state: cloned it into a scratch directory, rolled that clone's `HEAD`
back two real commits, and ran the actual detection logic, a real `git
pull --ff-only`, and a real `stow -R` against a scratch fake `$HOME` --
confirmed the pull fast-forwarded correctly and the resulting symlinks
pointed exactly where the real ones do. The nwg-bar prompt and its
paired notification were fired for real and screenshotted together on
this machine. Also specifically checked `update-bar.json`'s two `exec`
fields against `nwg-bar`'s own documented gotcha (`docs/ARCHITECTURE.md`
-- no shell in its invocation chain, a bare `~` breaks silently): both
use an absolute path or a bare PATH-resolvable command, never `~`.

## 2026-09-14 (notifications: found the real fix for margin bleed -- blur_ignore_transparent, not smaller margins)

Supersedes the previous two entries' approach entirely. Reported again:
"the background is overflowing from the right, make sure that the
background never overflows" -- after widening margin back out for
breathing room, the same bleed from the original "external container"
reports was back, just smaller. Every fix up to this point had been
shrinking `margin` to make the bleed small enough not to notice at
normal viewing scale, which is a trade-off (less bleed always meant less
actual gap from the edge), not a real fix -- and this report is exactly
that trade-off failing to hold up once margin was widened again.

Found the actual fix instead of shrinking the number a third time:
`blur_ignore_transparent enable` in sway/config's `layer_effects
"notifications"` block. mako leaves its margin area transparent
(unfilled) in its own surface buffer, but without this flag SwayFX
blurred that transparent area anyway -- producing the sharp-cornered
rectangle of blurred-but-untreated background outside the rounded card
every previous report was actually about. This tells SwayFX to skip
blurring transparent regions instead, so that area now shows the real,
untouched background straight through, with nothing rendered there at
all.

Confirmed this is unconditional, not just "better at this margin":
deliberately put `margin` back to its original full `10,20` (the exact
values that caused the very first "external container" report) specifically
to prove the fix isn't margin-size-dependent, then zoomed to 700% on
both the top and right edges -- nothing bleeds past the rounded card's
own border at any margin size now. Margin restored to `10,20`
accordingly; no more trade-off between breathing room and bleed.

## 2026-09-14 (notifications: right margin 2 -> 10, a real trade-off not a free fix)

Asked for "some margin from the right" -- the earlier fix for the
right-edge bleed bug (margin 20 -> 2) left the toast sitting almost
flush against the screen edge. Since mako bakes margin into the
surface's own pixel buffer (see the entry below), any nonzero value here
reintroduces some of that same bleed proportionally; there's no value
that gets both a visible gap and zero bleed. Landed on 10: still shows a
faint sliver at 400% zoom (checked directly rather than assumed), but
reads completely clean at actual viewing scale, confirmed via a normal
unzoomed screenshot.

## 2026-09-14 (notifications: top-edge bleed, same margin bug; caffeine icon collided with theme icons)

Two more real reports on the same notification work:

**"The notification toasts top background goes out of top border"** --
the identical margin-baked-into-surface bug as the earlier right-edge
"external container" fix (see that entry below), just on the top side of
the same surface. A zoomed screenshot of the real toast's top edge
showed a flat-topped blurred rectangle sitting above the actual
rounded/bordered card -- `margin`'s top value (10) was still baked into
the surface the same way its right value was. Dropped to 2, same fix,
same mechanism. Confirmed via `swaymsg -t get_outputs`: extent height
dropped from 92 to 84, exactly the 8px reduction, and a fresh screenshot
showed the rounded top border as the true top edge, still clearing the
waybar with a small gap.

**"Shows the icons of the dark and light mode"** -- caffeine-toggle.sh's
on/off notification icons (weather clouds-night/clear-day) are visually
identical to the actual sun/moon icons theme-toggle.sh uses for its own
light/dark mode notifications, so the caffeine notification read as
"another theme toggle" at a glance. Papirus's dedicated
caffeine-cup-full/empty icons looked like the obvious fix but turned out
to use `fill:currentColor` internally (confirmed directly, not assumed
from the "panel" category the way this repo usually shorthands
"symbolic = currentColor") -- the same near-invisible-on-dark-background
problem already hit and documented elsewhere in this repo. Switched to
`apps/caffeine.svg`, the real Caffeine app's own icon (confirmed no
currentColor) -- no real-fill on/off pair exists, so both states share
one icon, and the notification's own title text ("Caffeine on"/"Caffeine
off") is what actually distinguishes them.

## 2026-09-14 (notifications: max-visible=1 -- multiple stacked toasts can't each get an independent glass card)

Same "remove that external container" report as the entry below, but
this time with 5 notifications stacked instead of 1 -- and this time the
actual cause was architectural, not another color/margin value to tune.
Confirmed directly via `swaymsg -t get_outputs`: 3 simultaneously-visible
notifications reported as a *single* 276px-tall layer-shell surface
(3x92), not three separate ones. mako renders every currently-visible
notification as rows inside one shared surface -- SwayFX's
`corner_radius`/`blur` apply to that whole surface, with no way to round
or glass each row independently, since the compositor has no concept of
mako's internal row boundaries. Only the true outer edge of the shared
panel ever gets the glass treatment, no matter what.

Fixed by sidestepping the shared-surface case entirely: `max-visible=1`
means at most one row ever exists in that surface, so it always IS the
single glass card. Confirmed queuing still works correctly rather than
dropping notifications (`makoctl list -j` after firing three in a row
showed all three retained). Also had to suppress mako's own "(N more)"
overflow placeholder (`[hidden]` criteria, `invisible=1`) -- without
that, the placeholder becomes a permanent second row the moment
anything queues behind the first, recreating the identical shared-panel
problem one row later. Verified live: three rapid notifications now show
as one clean independent card at a time, no placeholder, no shared
container.

## 2026-09-14 (notifications: root-caused "the external container" -- mako bakes its margin into the surface)

Reported directly on an annotated screenshot of the real toast: a
visible sharp-cornered rectangle surrounding the rounded/bordered card
itself, distinct from it -- "remove the external container". Several
of this session's own remote reproductions had actually been catching
the terminal window's own focused border by mistake (same corner_radius,
overlapping screen position) before this got isolated cleanly on an
empty workspace with no other windows at all.

Root cause, confirmed via IPC rather than guessed at colors again:
`swaymsg -t get_outputs` while a real notification was up reported this
layer surface's own extent as 440px wide -- 20px wider than the
configured `width=420`, exactly matching the old `margin=10,20,0,0`
right value. mako bakes its margin into the surface's own pixel buffer
rather than requesting true empty space outside a tightly-sized surface
via the layer-shell protocol's own margin fields. SwayFX's
`corner_radius`/`blur` operate on that full rectangular surface, so they
were rounding and blurring a 440-wide rectangle while mako's own
rounded, tinted, bordered card only actually draws across the left 420
of it -- the other 20px sat there as a plain sharp-cornered strip
showing raw blurred background with none of the card's own treatment.
That strip was the reported "external container".

Fixed by dropping the right margin to 2 (confirmed the reported extent
drop to 422 matches proportionally). Also dropped `blur_xray` -- ruled
out by direct isolation testing as this bug's cause, and not worth
keeping regardless since plain `blur` (blurring whatever's genuinely
behind the notification) is more honest for a popup that can appear over
any window than blur_xray's always-blur-the-wallpaper behavior, which
wofi specifically wants but a notification doesn't need. Verified live
at every step -- extent measurements before/after, clean reloads, and
screenshots on an empty workspace confirming a single glass card with no
separate container, on both single and stacked notifications.

## 2026-09-14 (notifications: 0.85 alpha read as opaque at this card's size, not glass)

Several rounds of remote guessing (pixel sampling, testing over wallpaper
vs terminal, checking for a first-frame blur artifact) hadn't found
anything wrong -- confirmed there was, in fact, a real problem, by asking
for and getting an annotated, zoomed (392%) screenshot of the actual live
toast: "Dark background" labeled the flat card body, "glass like
background" labeled specifically the rounded top-right corner. The blur
was only visibly doing anything right at that corner's edge antialiasing
-- the bulk of the rectangular body read as a plain opaque dark box, not
glass, despite `layer_effects "notifications"` genuinely having blur
enabled the whole time (confirmed earlier via `swaymsg -t get_outputs`).

Root cause, once an actual screenshot made it visible: wofi's own 0.85
alpha (copied exactly in the previous entry, deliberately not guessed)
works there because wofi's window covers a large fraction of the screen.
This notification card is roughly 1/10th that area -- the same 0.85
alpha leaves far too little of the compositor blur visible against that
much smaller surface for it to read as anything but solid. Dropped
`background-color` to 0x59 (~0.35 alpha) so blur actually dominates the
fill across the whole card. Verified live over both the raw wallpaper
and the dark terminal, confirming visible blur/depth across the entire
body (not just one corner) with text still legible in both.

## 2026-09-14 (notifications: one glass card, not glass-behind-glass)

Rejected directly, on sight, the moment it was live: "this is exactly
what i dont want... make that toast glass like not the background of the
whole toast." The previous entry's mistake, in hindsight: it copied
wofi's window+`#input` duality literally, but that duality exists in
wofi because the input field is a real, separate interactive widget
sitting on top of the window -- a toast's text isn't a second widget,
it's just the toast's own content. Layering a second, separately-tinted
panel behind the text on top of an already-glass card gave two
translucent layers competing on one small surface, which read as messy,
not glass.

Dropped the `<span background=...>` text-panel wrapper entirely,
reverting mako/config's `format=` back to plain `%s`/`%b`. Left
everything else from the previous entry untouched -- `layer_effects
"notifications"`'s blur/blur_xray, and background-color/border-color at
wofi's own 0.85/0.55 alpha -- since the card itself being glass was
never the part that was wrong, only the extra layer on top of it.
Verified live: `makoctl reload` clean, grim screenshot of two real
stacked toasts confirming one unified glass surface with text sitting
directly on it, no second panel.

## 2026-09-14 (notifications: replicate wofi's actual glass recipe instead of guessing)

Pointed directly at `wofi/style.css` as the reference after two rounds of
guessing hadn't landed: "that glass like background and text combination
is good and iconic, i would love to replicate that." Read it as ground
truth instead of eyeballing more screenshots -- wofi's glass is three
concrete, already-tuned numbers, not a vibe:

1. Real compositor blur (`blur`/`blur_xray` via `layer_effects`).
2. Window background at 0.85 alpha -- wofi's own history records trying
   0.62 first and finding blurred-wallpaper brightness washed out text,
   landing on 0.85 as the tuned fix.
3. A second panel (`#input`) layered on top at Surface0/0.45 alpha, not
   a flat solid box -- the actual source of the "text combination" look.

Applied the same three numbers to mako, not new ones: `layer_effects
"notifications"` gets `blur`/`blur_xray` back (shadows still
deliberately left off -- separate real finding, see the entry below: two
stacked toasts blend their shadows into one shared halo, which wofi
never hits showing only one window at a time); mako's
`background-color`/`border-color` moved to the exact same 0.85/0.55
alpha as wofi's window/border; the text-panel span from the previous
entry recolored from an arbitrary Lavender tint to Surface0 at wofi's
own 0.45, matching its `#input` by color, not just by being translucent.

Verified live at every step: both `swaymsg reload` and `makoctl reload`
clean, and grim screenshots of two real stacked toasts over both the
terminal and Zen, confirmed against `wofi/style.css`'s literal values
rather than judged by eye alone.

## 2026-09-14 (notifications: glass belongs behind the text, not the whole card; dropped the shared shadow halo)

Two more real problems reported live after the previous blur revert
(see the entry below), fixed properly rather than reverted further:

**"Why do we have a translucent container behind all the toasts"** --
SwayFX's shadow effect on the notifications layer surface blends between
two stacked toasts (mako has no between-notification gap setting), so
their individual soft shadows merge into what reads as one shared dark
halo behind the whole stack rather than two separately-shadowed cards.
Dropped `shadows enable` from `layer_effects "notifications"` in
sway/config, kept `corner_radius` alone -- still real rounded corners,
no shared halo between stacked toasts.

**"Toast text background is solid, not glass-like"** -- the actual
original ask, clarified: glass behind the *text specifically*, with the
card itself staying a plain solid color. The compositor blur tried
earlier made the whole card translucent instead, the opposite of this.
mako's `format` is real Pango markup (`markup=1`, confirmed in `man
mako(5)`'s FORMAT SPECIFIERS section) -- wrapped `%s`/`%b` in
`<span background=...>` to give the text its own tinted backing distinct
from `background-color` above. Real bug found getting there: Pango's own
documented `bgalpha=` span attribute breaks mako's config parser outright
here -- confirmed directly, `makoctl reload` fails with "Unable to parse
configuration file" with it present, succeeds without it, on an
otherwise-identical line. Worked around with an 8-digit RGBA hex
straight in `background=` instead (`#CDD6F42E`/`#CDD6F41A`, Lavender at
~18%/~10%) -- confirmed this both parses cleanly AND actually renders
translucent via grim screenshots, not just accepted syntax that renders
opaque.

Verified live at every step, not just via `swaymsg -t get_outputs`'s
effects flags: both `swaymsg reload` and `makoctl reload` clean, and
grim screenshots of two real stacked toasts showing a clean edge between
them and a visible lighter chip behind each line of text, not the whole
card.

## 2026-09-14 (fix: caffeine keybind was unsearchable in keybind-search.py)

Reported: searching for the caffeine keybind in `$mod+Shift+slash`'s
picker returned nothing recognizable. Root cause: `keybind-search.py`
only ever takes the single comment line immediately above a `bindsym` as
its description (documented in its own module docstring, an existing
convention this whole file already follows for every other binding) --
the line directly above this one was the tail end of the
duplicate-binding bug post-mortem from the entry below
("free -- checked against both literal binds and every $left/$down/$up/"),
never meant as a description at all. Added an actual one-line
description immediately before the bindsym; verified by running
`parse_sway()` directly and confirming the real parsed entry, not just
assuming the fix would work from reading the script.

## 2026-09-14 (fix: notification "glass" made the whole toast see-through, not just tinted)

Reported directly, with a screenshot, as real visual damage: the
compositor blur added in the notifications entry below made mako's
entire toast translucent, showing the blurred wallpaper straight through
the whole card behind the text -- not a subtle glass tint, a literal
window into the desktop where a solid notification card should be.
Verified live with real screenshots (grim, not just `swaymsg -t
get_outputs`'s effects flags) over both the terminal and Zen before and
after to confirm the actual visual difference, not just the IPC state.

Root cause: mako's config format has no way to give only the text/icon a
glass panel while keeping the card's own background opaque -- no
per-region backgrounds, no image layers, unlike wofi's real GTK CSS
(which achieves its glass look with an actual layered sheen gradient).
`blur`/`blur_xray` in sway/config's `layer_effects "notifications"`
block apply to the *entire* layer surface, so there's no way to scope
that pair to just a portion of the toast within mako's plain
flat-color config. Removed both, keeping `corner_radius`/`shadows` (a
real, uncontroversial improvement, confirmed live) and reverting
mako/config's background-color from 0xd9 back to the original 0xfa
opacity -- needed once nothing is blurring what would otherwise show
raw and unblurred through a more transparent value.

## 2026-09-14 (fix: caffeine keybind's own reload broke sway with "There are errors in your config file")

The $mod+Shift+k caffeine binding added earlier today (see the
notifications/caffeine entry below) turned out to break sway's own
config on reload -- the red swaynag error bar, reported directly with a
screenshot. Root-caused by bisection rather than reading the message
(swaynag's actual detailed text isn't recoverable after the fact -- it's
piped to swaynag's stdin once and never logged anywhere else, confirmed
checking both `journalctl` and sway's own stderr log with nothing
there): `$up` is set to `"k"` up top (the vim-style h/j/k/l direction
variables), and `bindsym $mod+Shift+$up move up` further down the file
resolves to that exact same combination after variable substitution --
sway treats that as a genuine duplicate binding and throws the same
error swaynag for it as any other config problem. A literal grep for
`+k` never would have caught this (the collision only exists after
variable expansion); confirmed the real cause by testing $mod+Shift+j
next (same class of collision, with `$down`/move down) before landing on
$mod+Shift+a, checked against every one of $left/$down/$up/$right's
expansions this time, not just a literal-text grep. Verified live:
killed the stale swaynag, reloaded, confirmed a fresh one doesn't
respawn.

## 2026-09-14 (lid-timeout-poweroff: root-caused why it never actually fired; idle-lock bumped to 15 minutes)

Reported: the laptop died from battery drain overnight instead of cleanly
powering off from the lid-closed-30-minutes hook. Root-caused rather than
re-tuning the timeout blind -- `journalctl -b -1` on the affected boot
shows a real `suspend requested`/`PM: suspend entry (deep)` sequence with
*nothing after it*: no `lid-timeout-poweroff` logger line (the hook's own
`post/suspend` path always writes one, dry-run or real, per its own
design), no clean `systemctl poweroff`, nothing -- the boot's log just
stops, meaning the machine sat suspended until the battery physically ran
out, not until this hook's 30-minute timer fired.

Checked whether the hook itself was ever actually installed rather than
assuming the logic was at fault: confirmed
`/etc/lid-timeout-poweroff.conf` exists on this machine (its `TIMEOUT_SECONDS=1800`
matches the repo's copy exactly) but
`/etc/systemd/system-sleep/lid-timeout-poweroff` -- the actual executable
systemd-sleep hook, the one file that makes any of this run at all --
does not exist. The config's reference copy made it into place at some
point; the script itself never did. Nothing in `install.sh` or
`docs/ARCHITECTURE.md` covers this step either -- root-owned
`/etc/systemd/system-sleep/*` hooks are outside anything `install.sh`
touches (same as `HandleLidSwitch=suspend` in `/etc/systemd/logind.conf`),
so this was never going to install itself; it needed one manual step that
was simply never done. That step, not yet run on this machine:

```sh
sudo install -Dm755 ~/dotfiles/systemd/lid-timeout-poweroff /etc/systemd/system-sleep/lid-timeout-poweroff
```

Recommend setting `DRY_RUN=1` in `/etc/lid-timeout-poweroff.conf` first and
closing the lid once to confirm the full close -> wait -> resume ->
detect-still-closed -> notify pipeline actually fires (the config file's
own comments describe exactly this safe-test workflow) before trusting it
for real with `DRY_RUN=0`. Couldn't verify the RTC wake alarm itself
end-to-end from here -- `rtcwake`/`/dev/rtc0` both need root, confirmed
present but not exercised.

**Idle-lock timeout: 5 minutes -> 15.** Asked to confirm screen-lock
correctly engages 15 minutes after real inactivity (with caffeine off)
without misfiring during long video playback.
`sway/.config/sway/idle/config`'s lock timeout was 300s; bumped to 900s,
with the dpms-off and suspend timeouts after it shifted by the same
relative gaps they already had (10/30 -> 20/40 min) rather than left
sitting ahead of the new lock time. Verified the video-safety concern
live instead of assuming the fullscreen `inhibit_idle` rule alone covers
it: `sway-audio-idle-inhibit.service` (a separate, always-running
service, independent of caffeine mode) holds a real wayland idle-inhibit
lock for as long as anything is outputting or receiving audio -- its own
journal logged `IDLE INHIBITED` live during this check -- which is what
actually protects a windowed (non-fullscreen) video with sound; the
fullscreen `inhibit_idle` rule in sway/config is the separate layer for
fullscreen specifically. Only real gap in either layer: a muted video in
a non-fullscreen window, inherent to how both detection mechanisms work,
not something the timeout value itself changes.

## 2026-09-14 (notifications: real glass effect, per-urgency accent; caffeine keybinding; Zen dark-mode fix)

Asked for the desktop's UI/UX and battery notifications to get a real pass.
Several separate, independently-verified fixes:

**Notification toasts actually get the glass treatment now.** mako's own
layer-shell surface (namespace `notifications`, confirmed live via
`swaymsg -t get_outputs` while a real toast was on screen -- mako only holds
one at all while something's actually showing) had no `layer_effects` block
in sway/config, unlike wofi's. mako/config's background-color alpha
(0xfa, ~98%) had nothing real to blur behind it as a result -- the exact gap
wofi/style.css's own history already diagnosed once. Added
`layer_effects "notifications" { blur enable; blur_xray enable;
corner_radius 12; shadows enable }`, and dropped the alpha to 0xd9 (~85%),
the same value wofi already settled on for this same base color. Verified
live: `effects` on the real layer surface now reports
`blur=True, blur_xray=True, shadows=True, corner_radius=12` where it was
all off/0 before.

Added a `[urgency=low]` section (Surface2 gray border) so low-urgency
toasts read as visually quieter than normal ones at a glance, the same
"dim gray = quiet/off" language waybar/sway already use elsewhere
(caffeine.inactive, bluetooth.disabled) rather than reusing the Mauve
accent for everything regardless of urgency.

**batsignal notifications had no icon at all** -- confirmed no default in
its own source, `-I` was simply never passed. Added
`-I battery-caution-symbolic` (freedesktop icon-naming-spec name,
confirmed present under Papirus/mako's icon-path) to
batsignal.service's ExecStart. Also audited every other notify-send call
across this whole repo -- every one of them already passes a real icon
except lid-timeout-poweroff's dry-run notification, which was missing one
too; fixed the same way (dialog-warning).

**Caffeine mode gets a keyboard path.** Was click-only via waybar's
custom/caffeine module until now. `$mod+Shift+k` (free, unused elsewhere
in sway/config) runs caffeine-toggle.sh directly -- same shape as
$mod+Shift+q/kill, an instant action with no picker window, not a
toggle-popup.sh binding.

**Zen Browser "doesn't follow dark/light mode unlike Chrome" -- two
separate, unrelated bugs, not one:**

1. Browser chrome (toolbar/UI) stuck dark regardless of system theme:
   about:addons has the static "Dark" theme add-on active instead of
   "System theme — auto" (confirmed in extensions.json) -- a manual
   theme-extension pick overrides the portal signal entirely, no
   config file controls this, only the Themes panel does. Needs a
   one-time manual fix in Zen: Settings -> Manage Themes -> enable
   "System theme — auto", disable "Dark".
2. Web content (sites' own `prefers-color-scheme` CSS) stuck light
   regardless of system/browser theme: `user.js`'s own
   `widget.use-xdg-desktop-portal.settings` fix (see the 2026-08-30
   entry further down / ARCHITECTURE.md's "Theme toggle robustness"
   section) only ever covered Zen's own chrome, never this. Found
   `layout.css.prefers-color-scheme.content-override` sitting at `0`
   ("always light") in prefs.js with no matching line in user.js and no
   mention anywhere in this repo -- a stray about:config value, not a
   documented choice. Pinned to `2` ("follow browser theme") in user.js
   so it can't drift back silently. (Zen's profile lives outside this
   repo, `~/.config/zen`, not stow-managed -- same as
   `/etc/lid-timeout-poweroff.conf` below, this entry is the only
   record of why.)

## 2026-09-13 (battery: dismiss stuck warnings on AC restore; auto-poweroff if the lid stays closed)

Two related battery/power-lifecycle fixes, committed together since both
touch batsignal/suspend behavior:

**Stuck low-battery notification on AC restore.** Reported: plugging in
during an active low-battery warning left the toast on screen, needing a
manual dismiss. batsignal's own `-p` flag was tried first and reverted --
confirmed directly in its source (`main.c`) that `-p` is one shared toggle
gating both charging *and* discharging announcements together, so it also
fired an unwanted "Discharging: 40%" toast on every unplug regardless of
level. The real fix adds zero notifications of its own instead:
battery-warning-dismiss.service watches `udevadm monitor` for the kernel's
own `power_supply` change uevent on ACAD, checks
`/sys/class/power_supply/ACAD/online` directly (same interface batsignal
itself polls, no upower dependency), and silently `makoctl dismiss`es any
currently-shown batsignal toast the moment AC actually comes back. Verified
running live (`systemctl --user status` -- active, enabled).

**Auto-poweroff after 30 minutes of the lid staying closed.** logind
already suspends on lid close (`HandleLidSwitch=suspend`); this hook
(`/etc/systemd/system-sleep/lid-timeout-poweroff`, root-owned, NOT
stow-managed -- system-sleep hooks only run from `/etc`, the repo copy
here is reference-only) rides on top rather than replacing it. On the
`pre` suspend hook it arms a real hardware RTC wake alarm
(`rtcwake -m no -s 1800`) -- a plain suspend halts the CPU, so only a
genuine RTC interrupt can wake truly-suspended hardware with nobody
touching it. On `post` (resume, for any reason) it checks whether the lid
is *still* physically closed; if so, nothing woke it on purpose, so it
powers off for real. If the lid's open, a person woke it and the pending
alarm is simply superseded. `DRY_RUN=1` in the config swaps the real
poweroff for a notification so the whole close/wait/resume/detect
pipeline can be verified without losing a session.

## 2026-09-07 (mako: wider notification toasts, less square)

Reported: notification popups read as more square than the config's own
350x150 numbers suggested. Root cause, confirmed via `man mako(5)`:
`width` is a fixed value, but `height` is a documented *maximum* --
"notifications whose text takes up less space are shrunk to fit". Most
of this desktop's own notifications are short (1-2 lines), so height
was already shrinking well below its old 150px cap while width sat
rigidly at 350 regardless -- boxier in practice than the raw numbers
alone imply, especially with a 48px icon eating into the narrower
content column next to it. Widened to 420, and lowered the height cap
to 130 (still generous for a wrapped 3-4 line body) so even the
longest real notifications stay a clear horizontal toast shape, not
just the short common-case ones.

## v1.6.3 -- 2026-09-07

python-mutagen got installed, clearing the blocker every prior entry on
this feature had to work around. Immediately surfaced one more real
bug: `addyt` failed with "Access to local files via TCP is not
allowed" -- a real MPD security restriction (local-filesystem `add`
outside music_directory is only trusted over a Unix socket, never TCP,
even to 127.0.0.1). Fixed with a one-line change to rmpc's own config
(`address: "127.0.0.1:6600"` -> the Unix socket MPD's systemd unit
already exposes at `/run/user/1000/mpd/socket`, confirmed already
listening, no MPD-side config change needed). Verified for real this
time: ran the actual keybinding code path end-to-end and confirmed via
`rmpc queue`/`status` that a real new song was added, played, and
(being a short test clip) correctly auto-advanced afterward -- not
just an exit code, an actual result read back. This closes the "known
gap" v1.6.0 through v1.6.2 each had to leave open. PATCH bump: another
fix to a real, confirmed defect.

## v1.6.2 -- 2026-09-07

Root-caused the wrong-song bug reported against v1.6.1's rmpc
integration: `rmpc addyt` exits 0 even when the download genuinely
fails (confirmed directly in a log, not inferred), so the old
`if add.returncode != 0: return` check could never fire, and
`rmpc play 0` ran unconditionally every time, playing whatever was
already at queue position 0 -- exactly the reported symptom.
`play_music()` now snapshots the real queue before and after `addyt`
and only plays if exactly one new file actually appears, using its
real reported position rather than assuming 0. Also added persistent
logging (`~/.local/state/music-search/music-search.log`, rotated) for
music-search.py -- every subprocess command, exit code, and output,
truncated sensibly so verbose commands like yt-dlp's search dump don't
crowd out the useful entries, plus any unhandled exception's full
traceback, so bugs like this one are diagnosable from the log alone
next time. Along the way, found mako's `[urgency=high]` has never
matched anything real (the spec only defines low/normal/critical) --
every error notification's "never auto-dismiss" treatment was silently
inert since it was added; fixed to `[urgency=critical]`, verified via
`makoctl list`. PATCH bump: fixes to real, confirmed defects.

## v1.6.1 -- 2026-09-07

v1.6.0's YouTube play redesign got immediate hands-on use and turned up
three real bugs verification hadn't caught: audio mode played through a
headless, windowless mpv process with no way to stop/skip/control it at
all (fixed by routing music through rmpc's own `addyt` + opening rmpc,
so every existing rmpc/MPD control just works); video mode's mpv window
never received keyboard focus, so every mpv keybind silently went
nowhere (fixed with `focus` on its for_window rule, re-verified this
time by actually sending a keypress and reading mpv's own IPC state
back, not just confirming the window existed); and the search felt
broken for ~2-3s between pressing Enter and results appearing, with
nothing on screen to say it was working (fixed with an immediate
"Searching..." notification). Also removed the persisted audio/video
toggle in favor of two direct keybindings (Mod+Shift+Y video,
Mod+Ctrl+Shift+Y music) -- reported simpler than remembering which mode
was last set. See `docs/ARCHITECTURE.md` for the full detail on each.
One real gap not glossed over: the music path needs `python-mutagen`
(added to `packages/pacman.txt`), not yet installed on this machine, so
its success path is verified only up to the point that dependency
blocks it. PATCH bump: these are fixes to real defects in what v1.6.0
shipped, not new capability.

## v1.6.0 -- 2026-09-07

Two direct fixes/additions on the desktop side: waybar's clock/date pill
had an intermittently-vanishing left corner (a negative-margin GTK
box-overlap bug, fixed by dropping the margin to 0); and Mod+Shift+Y's
YouTube search now plays the picked result immediately via mpv instead
of downloading first, with a persisted toggle (Mod+Ctrl+Y) between
audio-only and real video, and the original download behavior preserved
under its own key (Mod+Shift+Ctrl+Y). See the two dated entries below
for the full detail on each. MINOR bump: the play+toggle capability is
genuinely new, not just a fix.

## 2026-09-07 (waybar: fixed the clock/date pill's intermittently-vanishing left corner)

Reported bug: the time+date cluster in the center of the bar would
sometimes have its left corner just not render, then look normal again
after a while -- not constant, not reproducible on demand.

Root cause: `#clock` (the date pill) had `margin-left: -8px`, deliberately
pulling it left of its own allocated box to sit flush against `clock#time`
(the plain-text time to its left) so the pair would read as one unit. A
negative margin means GTK paints outside the module's own allocated
rectangle -- and `#clock` lives in `modules-center`, which waybar
re-centers on the bar every time `modules-left`/`modules-right`'s total
width changes. `network#speed` right there in `modules-left` already has
its own comment admitting its text width "changes digit count constantly"
(12KB vs 1.2MB vs 999B) -- so the center group was being re-laid-out
continuously, and the negatively-margined region only reliably repainted
on some of those passes, not all. That's exactly "sometimes doesn't
appear, then becomes normal" instead of a constant glitch.

Fixed by dropping the margin to `0` instead of `-8px` -- still tighter
than the shared `4px` every other pill gets, but never painting outside
`#clock`'s own box, so there's nothing left for a relayout to intermittently
clip. Restarted waybar for real to apply it (config/CSS edits don't
hot-reload -- confirmed again, same as the network#speed investigation
already noted elsewhere in this file); came back up clean, no CSS parse
warnings, bar configured normally. Visual confirmation of the fix itself
(whether the corner still ever vanishes) is still pending -- that part
needs eyes on the actual screen, not just a clean process restart.

## 2026-09-07 (music-search.py: play by default, mpv, audio/video toggle)

Mod+Shift+Y's Enter used to download an mp3 into ~/Music before you could
hear or see anything -- changed so it plays the result immediately
instead, via mpv (already installed, v0.41.0, ships its own yt-dlp hook
so a bare `mpv <youtube-url>` resolves and plays with no extra plumbing --
confirmed live, not assumed). Chose mpv over reusing MPD/rmpc
specifically because MPD's whole design center is a curated persistent
library, the wrong tool for "stream this one URL right now, don't add it
to anything".

Whether Enter plays audio-only or a real video window is controlled by a
new persisted toggle, `media-play-mode.sh` (Mod+Ctrl+Y) -- same
state-file pattern as `notification-mode.sh`/`theme-toggle.sh`. The
active mode is echoed straight into the wofi search prompt itself
("Search YouTube (audio)..." / "(video)...") so it's never a guess which
one is live. The original download-to-library behavior wasn't removed,
just moved off the default action: `--download` (now Mod+Shift+Ctrl+Y)
reuses the same search/pick code and does exactly what this script
always did.

A real bug caught during verification: mpv/yt-dlp's own "best" format
selection picked a 4K stream with zero regard for whether this machine
could actually decode it smoothly (dropped-frame count climbed
continuously in a live test) -- video mode now explicitly caps at 1080p
instead of trusting the untouched default.

Verified end-to-end through the actual sway keybinding's real code path,
not just raw mpv calls in isolation: `wtype` simulated real keystrokes
into the live wofi popups (typing a search query, picking a result) for
both audio and video modes and for `--download`, and mpv's own JSON IPC
socket confirmed real playback progress (`time-pos` actually advancing),
not just a process staying alive. Video mode's window was confirmed via
`swaymsg -t get_tree` mid-playback: real app_id `mpv`, floating,
correctly sized and centered per the new `for_window` rule. See
`docs/ARCHITECTURE.md`'s own entry on this for the full detail. MINOR
bump: a real new capability (play + a toggle that didn't exist before),
not just a fix.

## v1.5.1 -- 2026-09-04

Fixed two real flash bugs, each with a specific, identified cause rather
than a general polish pass: `background-attachment: fixed` was forcing a
full repaint of the body's (expensive, multi-gradient + noise-textured)
background on every scroll position change, visible as a white flash on
the Features anchor jump; and the carousel's transition animated `filter`
alongside `transform`/`opacity`, and unlike those two, `filter` isn't
compositor-only, so it forced a real repaint every frame. Also added
`scroll-behavior: smooth` for anchor links, `img.decode()` gating before
carousel autoplay starts, and the Cross-Document View Transitions API for
genuine cross-page navigation fades. PATCH bump: fixing real, reported
rendering bugs, not new capability.

## v1.5.0 -- 2026-09-04

Four direct fixes/additions: the screenshot carousel felt rushed (slower
dwell, gentler transition curve); clicking "Features" in the nav scrolled
past the section's own title, hidden under the sticky nav (fixed with
`scroll-margin-top`, applies to any future anchor-linked section too); a
live version badge next to the hero title, fetched from GitHub's tags API
at page load rather than hand-typed (real semver comparison, not just
trusting API array order); and the wind-emoji brand icon dropped for a
text-only wordmark (echoing the H1's own serif+gradient treatment), with a
real bug fixed along the way -- it was inheriting the site-wide link-hover
underline. MINOR bump: the version badge is genuine new capability, not
just a fix.

## v1.4.0 -- 2026-09-04

A full glassmorphism redesign of the hero, matching a shared reference
mockup's style (confirmed as a Gemini-generated AI image first, and
deliberately skipped the parts of its description that read as AI-mockup
filler unrelated to an actual website -- a fake OS status bar, a made-up
app name, gold/brass bars -- rather than implementing every literal
detail). Page-wide dark charcoal-to-amethyst gradient background with a
subtle grain texture; hero content now lives inside a real glass card
(background blur, inner highlight, deep shadow, ambient glow); wordmark
switched to a serif font with a purple-to-silver gradient; buttons got
real glow and a genuine frosted-glass ghost button; the screenshot gallery
rebuilt as an actual layered 3D card-deck instead of a flat single-image
swap. MINOR bump: a real new visual capability (the glass card system,
the card-deck carousel), not just a bug fix.

## v1.3.2 -- 2026-09-04

Direct follow-up: the scroll-pin from v1.3.1 felt sluggish, and tying page
scroll to the screenshot gallery was the wrong idea in the first place --
"let the scroll behave normally... if a user want to see the screenshots
then he can just do something there." Removed `.hero-zone`/`position:
sticky` entirely; page scroll is now completely untouched by the hero.
`assets/carousel.js` rewritten as a fully self-contained autoplay carousel
(3.2s timer, pauses on hover, real clickable dots) with no scroll listener
at all. Added a soft ambient gradient glow behind the hero content and a
subtle fade+rise entrance animation for a grander first impression, per
direct request. PATCH bump: fixing a UX regression just shipped, not new
capability.

## v1.3.1 -- 2026-09-04

Fixed two real bugs in the hero (copy button drifting on horizontal code
scroll, the page visibly scrolling while images changed underneath it) and
redesigned the layout to match direct feedback -- a real scroll-pin
carousel instead of a 3D wheel, eyebrow repositioned, install snippet
de-duplicated, two more screenshots. PATCH bump: fixes to real, reported
UX bugs plus refinement of an existing feature, not a new capability.

## 2026-09-04 (hero redesign: scroll-pinned slide carousel, real layout fixes)

Direct feedback on the hero: the copy button drifted toward the middle on
horizontal code-block scroll, the 3D image wheel made the page visibly
scroll down while images changed underneath it ("bad UX... the page should
stay put"), images crowded the text column, the eyebrow line competed with
the title for top billing, and the install snippet was redundant with the
one already in the #install section below.

**Copy button fix**: it's an absolutely-positioned child of `<pre>`, and a
scrolling `<pre>` (`overflow-x: auto`) drags its own absolutely-positioned
children along with the scrolled content. Moved `overflow-x` to the inner
`<code>` element instead, in both `assets/style.css` and `assets/docs.css`
-- `<pre>` itself stays static now, so the button never moves regardless of
how far the code scrolls.

**Real scroll-pin, not scroll-jacking**: `.hero-zone` (350vh) wraps the
actual hero, which is `position: sticky` -- while the user scrolls through
that extra height, the hero visually stays in place, and
`assets/carousel.js` (rewritten) maps scroll progress *within* the zone to
slide+fade transitions between the 5 screenshots via CSS class changes only
(`.active`/`.prev`). Never calls `scrollTo`/`preventDefault` -- the page
keeps scrolling completely normally the whole time, this only ever reads
`scrollY`. Once scrolled past the zone, the sticky pin releases on its own
(plain CSS behavior, no JS needed for that part) and the page continues
into Features. Disabled entirely below 860px -- mobile viewport height
isn't stable enough (address-bar collapse changes `100vh` mid-scroll on
most mobile browsers) for a pin effect to be reliable; falls back to plain
static flow showing just the first screenshot, via the same
`scrollableRange<=0` guard already in the carousel math rather than a
separate mobile code path.

**Layout**: eyebrow moved from above the title to below the tagline (no
longer fighting the title for attention), the hero's own install-snippet
code block removed entirely (kept only in #install below, no duplication),
CTA row pinned to the bottom of the text column via `margin-top: auto`.
Structure top-to-bottom now matches what was asked for directly: title
(bigger) -> tagline -> eyebrow -> CTA row, images on the right.
Hero-text/hero-image gap increased (3.5rem -> 5.5rem) and the image
column's flex-basis reduced (480px -> 400px) for real breathing room.

**Two more screenshots** (keybind-search's live fuzzy list, the emoji
picker) join the existing three for a 5-image gallery, each with its own
slide-dot indicator. Tried `notification-history.py` first but it was
empty on this machine (nothing to show) -- swapped for keybind-search
since it's guaranteed non-empty, real, colorful content instead of an
empty list.

Verified live the way every other site change this session has been:
pushed, waited for a real build, then pulled the actual served HTML/CSS
and confirmed the DOM structure (image order, eyebrow's new position
relative to the tagline and CTA row, the install-snippet's removal from
the hero, all 5 images and the fixed copy-button CSS deployed correctly).
The visual feel of the scroll-pin itself isn't something `curl` can verify
-- confirmed everything the tooling here can check (structure, CSS, JS
syntax, live deployment), but the actual in-browser scroll experience is
worth checking directly.

## v1.3.0 -- 2026-09-02

A new Keybindings page (generated from the same live config parsing the
desktop's own keybind-search tool uses), a real thumbnail-quality fix in
music-search.py, a hero redesign (multi-screenshot scroll-driven rotation,
a much shorter tagline, cleaner header and feature grid), copy-to-clipboard
buttons site-wide, and a deep, multi-round fix for the CHANGELOG/
Architecture pages' rendering -- what looked like one bug turned out to be
several, ending in a genuinely reusable lesson about how kramdown handles
angle-bracket text differently from GitHub's own renderer. MINOR bump: real
new capability (the keybindings page, the hero redesign, copy buttons) plus
real, previously-invisible rendering bugs fixed.

## 2026-09-02 (site polish: keybindings page, real bugs found and fixed, hero redesign)

A batch of direct site feedback: fix the CHANGELOG page's real bugs, add a
proper keybindings page with its own header entry, fix a pixelated thumbnail
in the music player, add copy buttons to code blocks, redesign the hero with
multiple screenshots in a scroll-driven rotating wheel, cut the tagline down
to one line, redesign the header (no bottom border) and the feature grid.

**docs/KEYBINDINGS.md**: new page, every Sway and Tmux keybinding, generated
from the same live parsing `scripts/.local/bin/keybind-search.py` already
does (real config lines + their own comments) rather than hand-typed
separately. Wired into the header nav and homepage doc-card grid on both
`index.html` and the shared `_layouts/docs.html`.

**music-search.py**: thumbnail pixelation fixed -- `mqdefault.jpg` (320x180)
swapped for `hqdefault.jpg` (480x360), confirmed reliably available the same
fixed-URL way the original was verified, a real (measured, not assumed)
quality-vs-latency tradeoff documented in the code.

**Hero redesign**: tagline cut from three sentences to one line, per direct
feedback ("small to the point and sweet"). Two new screenshots (wofi
launcher, power menu -- both safe to capture directly, no window content
exposed) join the existing desktop shot in a real CSS 3D "wheel"
(`assets/carousel.js`) that rotates with scroll position, pure scroll-read,
never scroll-jacks. Header switched to a floating pill nav with no hard
border-bottom (same rounded-module language `waybar` already uses on the
real desktop). Feature grid got a corner-glow accent, hover lift, and a
small icon badge per card instead of a plain left-border stripe.

**Copy-to-clipboard button** (`assets/copy.js`) on every code block
site-wide -- one script, works on the homepage's install snippets and every
doc page's real fenced code blocks alike.

**The CHANGELOG page's "real bugs" turned out to be much bigger than they
first looked**, and took several genuine wrong turns to fully resolve --
worth recording in full since each one taught something different about how
kramdown actually behaves, not just what the fix was:

1. A duplicate h1 heading (the layout rendered its own `page.title` *and* the
   content's own `# Title` line rendered a second one) -- straightforward,
   fixed by removing the layout's synthetic heading.
2. Fenced bash code blocks rendering as literal backtick text --
   `markdown: kramdown` / `kramdown: {input: GFM}` added to `_config.yml`
   (never explicitly set once the built-in Jekyll theme, which used to
   provide this implicitly, was replaced by the custom layout).
3. That config fix wasn't sufficient alone -- kramdown also requires blank-
   line separation between a fence and surrounding paragraph text to
   recognize it as a block at all (GitHub's own renderer is more lenient,
   which is why this was invisible reading the docs natively on GitHub).
   Fixed with a script that inserts blank lines around every fence --
   a first, buggier version of that script didn't track fence open/close
   state and inserted blank lines *inside* fences instead; caught via
   spot-check before it shipped, reverted, redone correctly.
4. Still 8 fences broken after that -- 3 more existed, indented 2 spaces as
   continuation content inside bullet list items, which the "starts with
   backticks" detection never matched (required column 0). Dedented all
   three to top-level fences rather than fight kramdown's exact nested-
   list-continuation indentation rules.
5. **The actual root cause of the page-wide cascading failure**, found only
   after all of the above still left entire sections rendering as
   completely raw, unprocessed markdown (not just fences -- bold, inline
   code, and headings too): a literal angle-bracket-wrapped placeholder
   inside backticks (`on-notify=exec paplay` followed by the word "file"
   wrapped in angle brackets), a notation this repo's prose uses
   throughout for "fill in your own value" (the words name, pid, id,
   etc., each the same way). Backticks do **not** protect against this
   the way they protect against Liquid tags -- kramdown's HTML-tag
   detection appears to run before code-span parsing fully isolates the
   content, sees the opening angle bracket as what looks like the start
   of a real tag, finds no matching closing tag anywhere in the rest of
   the document, and stops treating anything after that point as
   markdown at all. Confirmed by binary-searching the actual built HTML
   for the exact transition point between correctly-rendered and literal
   output, not guessed.
6. Fixed by removing the angle brackets from every genuine placeholder
   (just the bare word "file" instead of wrapping it) rather than entity-
   encoding them -- tried HTML entities first, which avoided the cascade
   but produced a *new*, different cosmetic bug: kramdown's code-span
   rendering correctly escapes its own content, including a literal
   ampersand, so the entity code itself became visible literal text in
   the browser instead of rendering back to a bracket character.
7. A handful of these weren't generic placeholders at all -- a real Rust
   generic type reference (`Property`'s song-typed variant) and rmpc's
   own angle-bracket RON keybind notation for its Escape and Ctrl-C
   entries (documented directly from its config.ron) lost real meaning
   when flattened the same way. Tried backslash-escaping the brackets
   next, which avoided the cascade but hit a third cosmetic bug:
   CommonMark spec says backslash escapes aren't processed inside code
   spans, so the literal backslash character itself showed up in the
   rendered page. Settled on plain English instead ("its Esc key entry",
   "the Song-typed Property::as_string variant") -- no bracket notation
   left to fight kramdown's parsing order over at all.
8. Also caught, separately: the earlier fix's regex only ever matched
   opening-tag-shaped patterns, so a quoted example of a real built page's
   title tag (opening and closing) had its opening half stripped while
   the closing half was left dangling, unmatched, in the text -- the
   exact same class of problem as the original bug, just self-inflicted
   this time. Reworded rather than re-escaped.

Every one of these eight was verified against the real, live-built HTML
after each fix -- not the source markdown, not assumed correct from the
config -- specifically because step 5's whole discovery only happened by
checking real output and finding it silently wrong days after step 2-4's
fixes had already shipped and looked fine from a cursory glance.

## v1.2.4 -- 2026-09-01

Direct feedback pointed at the live Architecture page: "optimize this ui and
make it more asthetic. instead of putting it in the table find other way to
better structure this page instead." The "Package map" table really was a
bad fit for its own content, not just visually plain -- 20 rows ranging from
a 6-character description to one over 2,400 characters, all forced into the
same fixed table columns.

Replaced it with a responsive card grid + native `details` for the five
genuinely long entries, entirely inside `docs/ARCHITECTURE.md` itself (one
source of truth, GitHub-native view benefits too) -- parsed the original
table with a small script rather than retype ~1,800 words by hand, verified
no content was corrupted or dropped before trusting it.

Added a real custom layout (`_layouts/docs.html`, `assets/docs.css`,
`assets/docs.js`) instead of the built-in Jekyll theme: a sidebar table of
contents built from the page's own real `h2` elements at view time (not a
hand-maintained list to drift out of sync with a 58-section document), with
scroll-based active-section highlighting, and the same Catppuccin Mocha
palette already used on the homepage. Applied via `_config.yml`'s
`defaults:` key (scoped per file path) rather than front matter in the
source files -- the same GitHub-native-rendering constraint hit once already
for `README.md` applies to `CHANGELOG.md`/`docs/*.md` too (all linked
directly from `README.md`), and `defaults:` assigns a layout/title with zero
change to the source file itself.

Considered a more complex transclusion-based alternative first (wrapper
pages + `include_relative`), built and started testing it, then discarded it
once `defaults:` was confirmed to solve the same problem with no new files
and no indirection.

Verified live: pushed straight to `main` specifically to get a real Pages
build to test against, polled for a real `"status":"built"`, then pulled the
actual built HTML for all three doc pages and grepped it directly -- correct
per-file titles, the new layout/cards present in the real output, all 20
package cards accounted for, and markdown processing inside the `details`
blocks confirmed via real `code`/`em` tags in the output, not literal
markdown characters.

## v1.2.3 -- 2026-09-01

Corrected a real inaccuracy in the previous release's own documentation,
found via the site's own live verification: `docs/ARCHITECTURE.md` claimed
`README.md` was reachable as a Jekyll-rendered page on the docs site --
`README.html` actually 404'd. Tried the standard fix and reverted it after
checking GitHub's own README renderer first (it renders unstripped front
matter as literal horizontal rules on the actual repo page). No content
change to `README.md` itself (net zero diff from v1.2.2). PATCH bump:
correcting a wrong claim in already-published documentation.

## v1.2.2 -- 2026-09-01

Renamed the repository to Vayu (after the Hindu god of wind -- Sway
tiles/moves windows the same way air moves) and replaced the docs site's
homepage with a real, custom, dark hero-layout page (name/tagline/install on
the left, a real desktop screenshot on the right) instead of the previous
stacked README-as-homepage layout, with the rest of the site switched to a
dark Jekyll theme to match. PATCH bump: identity/presentation and repo-
completeness work, not a change to how the desktop itself behaves.

## 2026-09-01 (renamed to Vayu, and a real custom dark hero-layout site)

Direct ask: rename the repo to something from Hindu mythology/history, make
the docs site dark instead of light, and redesign it around a specific
pattern -- name/headline on the left, a desktop image on the right, not the
previous stacked README-as-homepage layout.

**Renamed `arch_sway_setup` -> `vayu`** (`gh repo rename`), after Vayu, the
Hindu god of wind -- Sway tiles/arranges windows the same way air moves, and
"sway" itself means exactly that. Updated the local `origin` remote to the
new URL and confirmed a fetch actually works through it (not just assumed
the rename propagated). Propagated the new name everywhere it was actually
referenced: `install.sh`'s own curl one-liner and `REPO_URL`, and every
`github.com`/`raw.githubusercontent.com` link in `README.md` -- grepped the
whole repo for the old name first to find all of them, not guessed. Set the
repo's GitHub description and homepage URL to match.

**Replaced the stacked README-as-homepage site with a real custom
`index.html`** (repo root, no Jekyll front matter, so Pages serves it
untouched instead of wrapping it in a theme layout) -- a proper hero section
(name + tagline + install snippet + CTAs on the left, a real desktop
screenshot on the right), a feature grid, and links out to the full docs.
Dark by default, using this desktop's own Catppuccin Mocha palette directly
(the same colors already in `rmpc`'s own theme, `waybar/style.css`, etc.) so
the site reads as part of the same thing it documents rather than a generic
theme wrapper. Switched the Jekyll theme used for the *other* pages
(`CHANGELOG.html`, `docs/ARCHITECTURE.html`, `docs/VERSIONING.html`) from
`jekyll-theme-cayman` (light) to `jekyll-theme-slate` (one of GitHub Pages'
own built-in dark themes) so the whole site is consistently dark, not just
the new homepage.

**The desktop screenshot needed real care, not just a `grim` call.**
Checked the actual window tree first and found the real session had a
browser window with visible content on another workspace and a live tmux
pane on the currently-focused one -- a floating `rmpc` window doesn't cover
the full screen, so screenshotting it directly would have left tmux visible
in the margins. Switched to a genuinely empty workspace, moved `rmpc` there
via the scratchpad (confirmed via `swaymsg -t get_tree` that it was the
*only* thing on that workspace before capturing), then restored the
original workspace/window state afterward. Resized/compressed the result
(1920x1080 PNG -> 1600x900 JPEG, ~230KB) for a reasonable page weight.

Verified live the same way as every other change this session: pushed,
waited for the real Jekyll build to report `"status":"built"` (not just a
successful API response), then `curl`'d the actual homepage and every linked
doc page for real HTTP 200s and real content, not assumed correct from the
config alone -- caught one real miss this way: `README.html` 404'd (Jekyll
skips files with no front matter, same rule used deliberately for
`index.html`, just biting somewhere unwanted this time). Tried the standard
fix (empty front matter) and reverted it after checking GitHub's own README
renderer first -- it doesn't strip front matter, and rendered two literal
horizontal rules at the top of the actual repo page. Left `README.md` as a
plain passthrough instead; nothing on the site links to a local copy of it
anyway. Full reasoning in `docs/ARCHITECTURE.md`.

## v1.2.1 -- 2026-09-01

A real public GitHub Pages docs site (README.md as the homepage, CHANGELOG.md
and docs/*.md reachable from the same build), with README.md's own staleness
around mpd/rmpc fixed first since it was about to become that homepage. PATCH
bump: a documentation/repo-completeness gap fixed, not a change to how the
desktop itself behaves.

## 2026-09-01 (a real public docs site, and README.md fixing itself along the way)

Asked directly for a GitHub Pages site with an installation guide and detailed
docs. Confirmed it genuinely didn't exist yet (`gh api repos/.../pages` -> 404),
not assumed.

Checked `README.md` before building on top of it, since it was about to become
the site's homepage -- found it stale (no `mpd`/`rmpc` anywhere in the Desktop
Stack table, Repository Structure tree, or the manual `stow` example, despite
this session's whole termusic-replacement). Fixed all three.

No separate `docs/index.md` written -- Pages/Jekyll uses `README.md` as the
homepage automatically with no `index.md` present, and README.md was already a
complete install guide once the stale parts were fixed; a second site-only copy
would just be one more thing to keep in sync forever. `CHANGELOG.md` and
`docs/*.md` are reachable from the same build since Pages is sourced from the
repo root, not a `/docs` subfolder (`CHANGELOG.md` lives at the root, scoping to
`/docs` alone would have left it unreachable).

Added one file, `_config.yml` (repo root): `theme: jekyll-theme-cayman`, a
GitHub-Pages-supported built-in theme (no Gemfile, no extra build step,
confirmed via pages.github.com/themes) plus an `exclude:` list for every real
dotfile package directory so Jekyll only processes actual documentation.

Deliberately skipped taking a live screenshot for the README's existing
placeholder, even with the tooling right there -- checked what was actually on
screen first and found a real browser window with a personal email address in
its title and a live ngrok tunnel URL, part of the user's real session. A public
Pages screenshot is a published, hard-to-fully-reverse artifact; left the
existing honest placeholder rather than risk it unprompted.

Enabled Pages via the API once the content existed on `main` (source: `main`,
path `/`), then verified the actual build succeeded and the site was reachable
via a direct `curl`, not just a successful API response.

## v1.2.0 -- 2026-09-01

rmpc's theme went from a flat, two-color mapping to a richly-colored, deliberately
waybar-matched palette across three passes (playback header and toggles;
everything still left plain -- browser rows, table headers, preview metadata, tab
bar; then a request for a border-style selection instead of a filled background,
which surfaced and fixed a real bug where a malformed RON modifiers string
silently dropped rmpc's entire config back to built-in defaults). Also fixed a
real, reproducible-on-every-boot bug: `swayidle.service` staying dead after a
fresh reboot because systemd's own auto-start exhausts its restart budget before
the repo's own ordering fix gets a chance to run. MINOR bump: real new capability
(the richer theme) plus real fixes to things that were actually broken, found via
direct source-reading and a genuine post-reboot stability sweep, not assumed
correct from the config alone.

## 2026-09-01 (swayidle: fixed a real "dead on every boot" bug, found during a stability sweep)

Asked directly to check whole-system stability before cutting a release. A real
reboot had happened since the last check, which mattered: found
`swayidle.service` `inactive (dead)` on a completely fresh boot, not leftover
state. The existing idle-management entry already flagged this exact gap ("no
real reboot to verify against") -- the reboot found what the simulation missed.

Root cause: systemd's own auto-start (`WantedBy=default.target`) races
`dbus-update-activation-environment` and fails 4 times in ~7 seconds
(`WAYLAND_DISPLAY` not set yet) -- enough to hit systemd's default
start-limit-burst before `swayidle-startup.sh` (the script `sway/config`
already `exec`s later specifically to fix this ordering) ever runs. A plain
`systemctl --user restart` against a unit already in `start-limit-hit` is a
silent no-op -- no error anywhere.

Fixed with `systemctl --user reset-failed swayidle.service` added to the top of
`swayidle-startup.sh`. Confirmed the theory in isolation first (restart alone:
no effect; reset-failed + restart: active in under a second), then verified the
real fixed script in both its own branches (caffeine-on/off) live.

`sway-audio-idle-inhibit.service` has its own real crash history
(`coredumpctl`, several SIGABRTs on separate days) -- confirmed currently
healthy since this boot, not chased further since it isn't reproducing now.

## 2026-09-01 (rmpc theme, round three: no bg fill on selection, plus a real silent-failure bug found)

Direct follow-up: "the active item should not get the background
colorf but instead have a rounded colord border. and that quee
directories artists row elements should be colored each differentlly
right also same goes for that normal text as well." Pulled rmpc's own
Rust source this time rather than guess what's actually possible.

No per-item border capability exists in rmpc at all (confirmed from
source: `current_item_style` is a plain ratatui `Style`, fg/bg/
modifiers only, applied to a whole `ListItem`/`Row` -- no border
concept for individual rows anywhere, only around whole panes). Closest
honest substitute: dropped `bg` entirely, `current_item_style` is now
`fg: "#cba6f7"` with `Bold | Underlined` instead of a solid fill.

Found a real, serious bug building that: first wrote the modifiers as
`"Bold, Underlined"` (comma-separated) -- valid RON, wrong for how
`Modifiers` actually deserializes (rmpc uses `bitflags` v2, whose serde
support expects its own `Flag | Flag` format). This didn't just fail
that one field -- it silently dropped the **entire config** back to
built-in defaults, no error logged anywhere. Caught by comparing
`rmpc debuginfo` (correctly resolved every path standalone) against the
actual running instance's own log, whose `Resolved config` showed
`cache_dir: None` and every color as a plain ANSI name instead of any
real hex value. Fixed with the format the crate actually expects.

Also: traced `song_table_format`'s real row-rendering path and
confirmed (unlike the browser tabs) it genuinely applies per-column
`style` to actual row content, not just headers -- so Queue/Playlists/
Search table rows are now colored per column throughout, not only in
the header. And found a real, unfixable-via-config limit for the
browser tabs (Directories/Artists/Album Artists/Albums): their song
rows go through a different, style-blind render path
(the Song-typed `Property::as_string` variant discards `style` entirely,
confirmed in the function body) -- only the one-character type marker
per row is a real color lever there; left the inert per-field theme
values in place with a comment explaining why rather than deleting
them.

Verified live, including hitting the actual bug live before finding
its cause: relaunched, confirmed the full-default fallback via the log
comparison, fixed the modifiers syntax, relaunched again, confirmed
real hex values back in the resolved config, screenshotted the Queue
tab with a real song actually queued, and pixel-matched all four
column colors -- exact RGB matches. Ruled out a leftover background
block on the selected row via row-by-row pixel distribution, not a
single broad scan.

## 2026-09-01 (rmpc's theme, round two: colored everything still left plain)

Immediate follow-up: "can't we add some more colors to this tui and
make it more colorfull like our status bar?" The first theming pass
only touched the playback header and toggle cluster -- the file
browser, table column headers, preview metadata, tab bar, scrollbar,
and elapsed/bitrate line were all still plain default text. Went
through every remaining unstyled field, reusing the same waybar-matched
hues plus the two waybar colors nothing had used yet (Blue `#89b4fa` =
waybar's `#clock.time`, Rosewater `#f5e0dc` = waybar's wallpaper
button):

- Browser row markers (`symbols.song_style`/`dir_style`/
  `playlist_style`, all `None` before): Sky, Blue, Rosewater.
- Browser row text (Artist/Title, previously unstyled): Lavender and
  Sky, deliberately matching the playback header's own colors for the
  same fields.
- Table column headers (Artist/Title/Album/Duration, previously
  unstyled): Lavender/Sky/Rosewater/Peach -- header row only, actual
  song rows stayed mostly neutral so a long table stays scannable.
- `tab_bar.inactive_style` (previously empty): waybar's own off-gray
  `#6c7086` -- doubles as a real legibility fix, not just decoration.
- `preview_metadata_group_style` (was identical Yellow to its own
  label): Blue, now genuinely distinct from the label.
- `elapsed_and_bitrate` (had zero color): Green `#a6e3a1`.
- `scrollbar.ends_style` (previously empty): same off-gray as inactive
  tabs.

Verified the same way as before: relaunched, zero theme-parse errors,
screenshotted and pixel-matched. `dir_style`'s Blue only shows on the
Directories tab (Queue is the default), so switched tabs with a real
simulated keypress before screenshotting rather than treating a
zero-match result as evidence of a bug. Every color checked came back
an exact RGB match.

## 2026-09-01 (rmpc's theme: recolored by role, matched to waybar's own palette)

Direct feedback: "can we improve the theming of the music player here i
mean use some colors like our status bar and make it more asthetic."
The original theme was a literal, uniform string substitution (every
"blue" -> the same Mauve, every "yellow" -> the same Yellow, everywhere)
-- technically colored but nearly monochrome, Mauve+Yellow doing almost
every job. Read `waybar/style.css` first to see how it actually assigns
color (a different hue per module: Sapphire/dark-mode, Sky/wifi, Peach/
capslock, Teal/numlock, Maroon/pulseaudio, Lavender/notifications, a
literal `#6c7086` for every off-state), then recolored rmpc's theme by
UI role to match, not at random:

- Song title (previously no color at all): Sky `#89dceb`.
- Artist (was identical Yellow to the state badge above it): Lavender
  `#b4befe`.
- Volume number/%: Maroon `#eba0ac` -- literally waybar's own
  `#pulseaudio` color, the most direct possible match.
- Repeat/Random/Consume/Single toggles (all four previously shared one
  color pair): Teal/Peach/Sapphire/Lavender when active, waybar's own
  literal off-gray `#6c7086` when not, instead of a dimmed Mauve.
- `level_styles.info`: Mauve -> Sapphire, freeing Mauve to stay the
  one "selected/active" accent everywhere else in the theme (unchanged:
  `current_item_style`, `borders_style`, `tab_bar.active_style`).
- Every `#1e1e2e` (Catppuccin Base) -> `#11111b` -- grepped the repo
  first and confirmed `#11111B` is already the one shared dark surface
  across waybar, mako, wofi, nwg-bar, and sway's own border scheme;
  rmpc was the only thing still on the lighter Base tone.

Verified live: relaunched through the real keybinding, confirmed zero
parse errors in rmpc's own log, screenshotted the running window, and
pixel-matched specific coordinates against the theme's target hex
values -- title/artist/volume came back exact RGB matches, zero color
distance. Off-state toggles came back the right color family and
position, qualitatively confirmed (too fine-grained a target for exact
pixel matching on anti-aliased glyph edges).

## v1.1.0 -- 2026-08-31

termusic replaced entirely with mpd + rmpc (a real MPD daemon plus a
proper TUI client, zero third-party API dependency left in the music
stack), music-search.py gained real thumbnails in its results list,
rmpc's floating window got genuine compositor-level glass (SwayFX
blur, not opacity tricks) at a larger 60%/60% size, and every popup in
this desktop -- rmpc's window included now -- closes on Escape. MINOR
bump: new capability (mpd/rmpc replacing a whole subsystem), not just
a fix to something that was broken.

## 2026-08-31 (every popup closes on Escape -- rmpc's window was the one real gap)

Direct feedback: "all popup modals should also hide when esc key is
pressed as well." Audited every popup rather than guessing which ones
needed it: every wofi-based popup (`toggle-popup.sh`'s clients) already
closed on Escape natively, and nwg-bar (power menu) did too, confirmed
live with a real synthetic Escape keypress (`ydotool key 1:1 1:0`) after
opening each through its real keybinding.

rmpc's floating window was the actual gap -- tested the same way and it
stayed open. rmpc's own `config.ron` already binds its Esc key entry to
`Close`, but
that's an internal rmpc action (closes a modal *inside* rmpc), not
anything that knows about sway's scratchpad, so Escape was a no-op with
no internal modal open.

Fixed with a new script (`scripts/.local/bin/rmpc-hide.sh`, just the
same `swaymsg scratchpad show` rmpc-toggle.sh's second press already
runs) wired in via a per-window kitty keybinding override on rmpc's own
launch line -- rebinds Escape for that one instance only, before it
reaches rmpc's pty, `kitty.conf`'s global map table untouched. Verified
end-to-end through the real keybinding: window opened, focused,
Escape sent, `swaymsg -t get_tree` confirmed `visible: false`, rmpc
process and mpd.service both still alive throughout, then toggled back
open once more to confirm the existing show-path still works.

Known tradeoff, not a real loss: rmpc's own internal `Close` action is
also bound to its C-c key entry already, so it still has a working key, just
Ctrl+C instead of Escape for this window from now on.

## 2026-08-31 (rmpc: real compositor blur, not opacity tricks, plus a bigger window)

Direct, immediate follow-up to the entry right below: "lets make its
background glass like blury background and increase it size follow
the 60 percent width and increase the height accordinglly." The
opacity-only fix below turned out to be the wrong lever -- lowering it
just showed the wallpaper completely sharp through the window, which
reads as "see-through", not glass.

Real fix: this machine runs SwayFX (confirmed via `sway --version`),
which has genuine compositor-level blur already proven for wofi
(`layer_effects`). Added `blur enable` to rmpc's own `for_window` rule
in `sway/config` -- a plain `for_window`-settable property for ordinary
toplevel windows (no `layer_effects` block needed, that's layer-shell-
only), deliberately without `blur_xray` per SwayFX's own README
guidance for regular floating windows. The earlier per-window kitty
`background_opacity=0.3` override was removed once blur made it
unnecessary -- back to kitty's global 0.85, which turns out to match
wofi's own real working ratio (0.85 alpha + real blur) exactly.

Verified with a cleaner pixel test than the previous entry's: found the
highest-texture patch in a wallpaper-only screenshot, compared it
against the same screen region through the live window -- local
gradient energy dropped ~92% (9.85 -> 0.83), and the rendered pixels
were a smooth blended tone, not the sharp original or a flat color.
Text legibility reconfirmed intact.

Also resized: window was 1152x540 (60%/50% of the 1920x1080 output),
now 1152x648 (60%/60%) -- kept width as-is, grew height to match the
same percentage instead of a smaller, mismatched one. Confirmed live
via `swaymsg -t get_tree`.

## 2026-08-31 (rmpc's floating window: actually glass, not just technically transparent)

Direct feedback right after the mpd/rmpc migration below: "lets make
its background glass like." `background_color: None` was already set
in the theme (carried over proactively from termusic's own fix), and
kitty's global `background_opacity 0.85` was blending against it -- but
on a window this large (1152x540, over half the screen), that blend
wasn't perceptible enough to read as glass.

Fixed with a per-window kitty override on rmpc's own launch line only
(`-o background_opacity=0.3`, `scripts/.local/bin/rmpc-toggle.sh`) --
`kitty/kitty.conf`'s global 0.85 stays untouched for every other
terminal use.

Getting to a trustworthy number took a few wrong turns, worth recording
since they're easy to repeat: whole-window pixel averaging (comparing
against a same-position wallpaper-only screenshot) gave inconsistent,
sometimes backwards-looking deltas between opacity values, because the
average is skewed by however much text/UI happens to be on screen at
capture time, not just the background blend. Switched to sampling one
fixed, confirmed-empty patch of the window instead, at the real
toggle-triggered window position -- that gave a clean, reproducible
result: at 0.3, rgb(16.9, 15.0, 10.6) vs. a wallpaper-only rgb(24.0,
21.3, 15.1) for the identical region, a real ~7-9 point shift per
channel, in the same "dark glass" direction as every other translucent
surface in this desktop (waybar, mako, wofi, nwg-bar all read as
Deep-Midnight-tinted, not lightened). Confirmed text legibility held up
at 0.3 via a direct ASCII luminance dump of real rendered text, not
just the averages.

## 2026-08-31 (termusic removed entirely: mpd + rmpc instead)

Direct feedback: "termusic isn't of any use then, lets use a better tui
or cli local music player then and remove this damn termusic." Rather
than keep patching around its one real problem forever, swapped the
player out too.

termusic fully removed: package uninstalled, ~/.config/termusic/
deleted, termusic/ package and termusic-toggle.sh gone from this repo.
Every historical entry that talks about termusic is left as written --
real history, not rewritten.

mpd (official extra repo, mpd.service shipped by the package itself) is
the new backend -- zero third-party API dependency at all, just plays
real files. Confirmed its filesystem watcher genuinely works (dropped a
file into ~/Music with no clients connected, watched it get indexed
within seconds), a real improvement over termusic which had none.

rmpc (official extra repo, 3.3k stars, actively maintained) is the new
UI, an MPD client with no playback logic of its own. Validating find:
rmpc ships its own yt-dlp-based YouTube downloader too (confirmed
reading its source, real yt-dlp not Invidious) -- independent proof
music-search.py's own approach was the right one. Its own picker has no
thumbnails though, so music-search.py stays the actual search tool.

Theme/sizing/transparency/toggle rebuilt applying termusic's own
lessons instead of rediscovering them: rmpc theme dumped its real
default (one big RON structure with named colors threaded through the
whole layout, not a flat palette) and every color got substituted for
Catppuccin Mocha ("blue" specifically mapped to Mauve, matching its
role as this desktop's own "active" accent). background_color left
None from the start this time -- verified live, zero pixels of solid
background, Mauve dominant, glass worked on the first real launch, no
rediscovering the bug termusic needed a dedicated fix for.

Real scare resolved by finding the actual cause: rmpc debuginfo
reported the album-art protocol as the crude "Block" fallback instead
of "Kitty" -- traced to this session's own shell not being a real tty
(env vars inherited, not backed by a real terminal), not an actual
setup problem. Checked rmpc's own log from the real launch path instead
and found resolved_backend="Kitty", kitty_graphics="true" -- genuinely
active for the path that matters.

## 2026-08-31 (music-search.py: real thumbnails in the results list)

Reported directly: "only text doesn't make that much sense, show
thumbnail and title in each row." wofi's own img: dmenu markup handles
it (same mechanism notification-history.py already uses) -- just needed
a thumbnail source. YouTube's plain https://i.ytimg.com/vi/id/mqdefault.jpg
URL (confirmed directly with curl, not assumed) is simpler and more
reliable than the signed URLs in yt-dlp's own thumbnails JSON. Fetched
for all ~10 results concurrently (confirmed: ~0.4s together vs several
seconds serial), cleaned up after the picker closes either way.

Verified live: checked the temp directory's actual contents while the
real results popup was open (through the real keybinding, real typed
input) -- ten real, valid JPEG files, confirmed with `file`.

## 2026-08-31 (music-search.py: replacing termusic's broken search with our own tool)

Asked directly to build a replacement rather than live with the
URL-paste workaround. Checked ytfzf first (the obvious existing
alternative) and ruled it out -- read its source, its default search
path is a direct alias for Invidious search too, same dead network
already confirmed for termusic.

Built music-search.py on yt-dlp's own direct search instead (confirmed
independent of Invidious, ~2-3s for 10 results). $mod+Shift+y: wofi
prompt for a query, wofi list of results (title/uploader/duration --
duration shown after accidentally downloading a 3+ hour video once
during testing), downloads the pick as mp3 with embedded art/metadata
into ~/Music.

Two real bugs found and fixed while building this: (1) 2 of 3 real
test downloads hit YouTube's bot-check wall with yt-dlp's default
extraction -- fixed with --extractor-args
"youtube:player_client=android", confirmed directly that the same URLs
downloaded cleanly with it every time. (2) the completion
notification's icon (the track's own thumbnail) failed to load and the
thumbnail file was left undeleted -- yt-dlp sanitizes filenames
differently than the raw search-result title (a literal "|" becomes a
fullwidth "｜"), so reconstructing the filename from title silently
matched nothing. Fixed by finding the newest image file by mtime
instead of predicting yt-dlp's naming.

Verified fully live through the real keybinding with real typed input
(ydotool, not the script run directly): read actual search results
back via wofi's AT-SPI tree, downloaded a real track, confirmed with
ffprobe it's valid audio with embedded cover art, and confirmed via
termusic's own startup log ("1 created or updated") that it's genuinely
indexed by termusic's real library scanner. termusic's own `s` key is
left as-is; $mod+Shift+y is just the reliable path now.

## 2026-08-31 (every popup toggles now; termusic gets real glass, correct size, and a search diagnosis)

Three asks together: every keybinding-launched popup should toggle
(press the same key again to close it) and close on Escape; termusic
needs an actual transparent background and resizing to 60%/50% of the
output; and why doesn't termusic's YouTube search work at all.

Escape already worked for wofi and nwg-bar popups (both handle it
natively, confirmed rather than assumed -- nwg-bar's own Go source
calls gtk.MainQuit() on Escape release). Toggle needed real work: new
scripts/.local/bin/toggle-popup.sh, a marker-file-based wrapper every
wofi-based popup keybinding and the power menu now route through --
same key while its own popup is open closes it, a different key closes
whatever else is open first then opens the one requested. Verified live
for both a raw wofi process and nwg-bar (a different binary entirely)
to confirm it generalizes.

termusic doesn't use that script -- killing/relaunching it would stop
playback, since it's a real client/server app. New
scripts/.local/bin/termusic-toggle.sh uses sway's scratchpad instead:
verified directly (not assumed from sway's own ambiguous docs) that
`scratchpad show` on an already-shown scratchpad window genuinely hides
it again, and that the underlying process is untouched the whole time
(same PIDs, no disconnect logged, across a full hide/show cycle).

Real transparency bug found and fixed: kitty's background_opacity only
blends cells using the terminal's own default background -- termusic's
theme was painting an explicit opaque hex into every cell, defeating it
regardless of kitty's own setting (confirmed from termusic's own
source, not assumed). Fixed with termusic's own "native" theme value
(resolves to ratatui's Color::Reset, meaning "don't paint here"),
cascading through every panel in one edit since they all reference the
same field symbolically. Verified live: 0% of the window's pixels are
the old literal hex now; cross-checked the resulting dark blend against
a same-region wallpaper-only screenshot to confirm it's a real blend
against a coincidentally-dark wallpaper patch, not a failure to blend.

Resized to 1152x540 (60%/50% of the actual 1920x1080 output, computed
directly). A real bug hit building the toggle script: an early version
backgrounded kitty without detaching stdio, which could hang whatever
launched it -- fixed with setsid + redirected output.

YouTube search diagnosed to a real, external, unfixable-from-here root
cause: confirmed yt-dlp itself works fine (direct search succeeds), so
termusic's search specifically uses the public Invidious instance
network, not yt-dlp, for the search step. Tested every one of
termusic's five hardcoded fallback instances' actual search endpoints
directly: three return explicit errors (403 disabled, 401
unauthorized, anti-bot challenge page), two are unreachable. Checked
the live instance directory too -- zero of the 11 currently listed
instances have their public API enabled at all. Not a local network
issue, not fixable by upgrading termusic (checked upstream's current
changelog, still Invidious-based). Working mitigation: paste a direct
YouTube URL into the same search popup instead of a text query -- skips
the broken search step, goes straight to the already-confirmed-working
yt-dlp download path.

## 2026-08-31 (termusic: CLI music player, no local library or Premium needed)

Asked for a "beautiful CLI" music player with no local library and no
Spotify/YouTube Premium to lean on. Picked termusic -- its own README
says directly it downloads from YouTube/NetEase/Migu/KuGou for free, no
paid membership needed. Ruled out spotify-player/ncspot (both need
Spotify Premium to actually play anything, a restriction Spotify itself
enforces) and rmpc/cmus (both local-library-only, no cloud fetch at
all) directly against the constraint rather than assuming.

Confirmed the actual mechanic from its own source: `s` opens a
"Download url or search" popup, picks a YouTube result, downloads via
yt-dlp into ~/Music, plays -- works from a genuinely empty library.
Directly in Arch's official extra repo, no AUR/source build. Added
yt-dlp alongside it in packages/pacman.txt.

Real version mismatch found by checking: upstream master ships an
official Catppuccin-Mocha theme, but the installed package (0.13.2-1)
predates it -- confirmed directly by launching termusic and checking its
own bundled themes/ directory, genuinely missing. Copied the file in by
hand. Theme baked into tui.toml's [theme] section rather than left as a
manual step -- avoided guessing the TOML shape blind by launching once
with no config, reading termusic's own generated defaults, then writing
into that confirmed real shape.

Only tui.toml/server.toml/the one theme file stowed, not the whole
~/.config/termusic/ -- data.db/library2.db/playlist.log are runtime
state, same config-vs-state line this repo already draws for
~/.local/state/. Works because the directory already existed as real
(termusic creates it itself) before stowing -- confirmed with
`stow -n -v` that individual files get symlinked in, not the whole
directory.

$mod+Shift+m opens it in its own floating kitty window (sized/centered
via a for_window rule). Verified live: triggered the real keybinding via
simulated keypress, confirmed the floating window's position/size via
swaymsg, screenshotted it running -- 88.6% of its pixels are the exact
Catppuccin Mocha background hex, confirming the theme is genuinely
active in the real instance.

## v1.0.1 -- 2026-08-30

Patch release. The entire power-menu arc since v1.0.0 -- keybinding,
real per-action colors on the button chrome, glass+border on every
button, Tab-navigation fix, lean icon set, and this polish pass --
merged from `develop` in one fast-forward, tagged as a patch rather
than a minor bump per direct instruction. Everything below back to
v1.0.0 shipped in this version.

## 2026-08-30 (power menu polish: "Power off" label, thinner icons, real icon/label gap)

Three small asks together: rename Shutdown to Power off, thinner
icons, real space between icon and label -- nwg-bar stacks them with
zero gap of its own (SetImagePosition POS_TOP, nothing else).

Label changed in bar.json directly. Stroke-width dropped 2 -> 1.5
across all five icons, same Lucide path data. Icon size set explicitly
to 40px (-i 40) on both places nwg-bar launches from (waybar's
custom/power on-click, sway's $mod+Shift+p) -- nwg-bar's own 48px
default read as slightly oversized against the button padding. Actual
gap: image { margin-bottom: 10px; } in style.css -- image is the
element directly above the label in nwg-bar's own stack, no more
specific CSS node exists to target.

Verified live: read the padlock icon's rendered pixels back as ASCII
art before and after -- gap to the label went from ~9px to ~19px, a
real measured change. Confirmed via AT-SPI that the fifth button now
reports "Power off". Border colors from every earlier pass unaffected.

## 2026-08-30 (power menu, third icon pass: lean stroke icons, one family)

Direct feedback right after the Adwaita swap below: "older once were
better than this. i want lean icons just like the older once but just
different." The Adwaita set fixed meaning but lost the lean, thin-
outline look the originals had -- the actual ask was both at once.

Rebuilt all five from Lucide (a modern line-icon set, 24x24 grid,
consistent 2px stroke, no fill) -- found already vendored locally as an
npm dependency in an unrelated project on this machine, no network
fetch needed. lock/log-out/moon/rotate-cw/power path data copied
straight from Lucide's own per-icon source files into plain standalone
SVGs, same stroke weight across all five this time -- one coherent
family instead of a patchwork. Swapped stroke="currentColor" for a
hardcoded #CDD6F4 (same reasoning as every other icon fix this
session: raw file load, not icon-theme resolution, no reliable
currentColor context). Shutdown's `power` icon is functionally the same
ring+line symbol as before, just redrawn in the same lean style as the
other four.

Verified live: launched nwg-bar directly, read all five icons back as
ASCII art -- a genuinely hollow padlock, door+arrow logout, a thin
crescent moon, circular refresh arrow, power symbol, all at the same
visual weight. Confirmed the five border colors from the earlier pass
unaffected.

## 2026-08-30 (power menu: better icon shapes, four of five swapped for Adwaita's)

Reported directly: Suspend looked like "a circle with a vertical rod in
the middle", not meaningful -- asked for better icons generally.

Checked Papirus's own system-suspend-symbolic first and rejected it --
same ring-plus-dash concept already in use, wouldn't have fixed
anything. Used a crescent moon instead (Papirus's weather-clear-night
shape, recolored) -- the universal sleep symbol. Swapped Lock/Logout/
Reboot to Adwaita's own symbolic set too rather than leave a mismatched
patchwork next to one new icon. Shutdown untouched -- already correct
from the previous pass.

Every Adwaita source icon ships a hardcoded fill meant for light GNOME
toolbars (#2e3436) -- same issue already found and fixed for mako's
notification icons. Recolored to #CDD6F4 (this bar's own text color).
Full mapping in icons/README.md.

Verified live: launched nwg-bar directly, read all five icons' actual
rendered pixels back as ASCII art -- a real padlock, a clear exit
arrow, an unambiguous crescent moon, a circular refresh arrow, each
individually recognizable. Confirmed the five border colors from the
previous pass were unaffected.

## 2026-08-30 (power menu: keybinding, verified Tab nav without ever pressing Enter)

Added $mod+Shift+p to open the power menu (same gap every other
waybar-click-only picker already had fixed), and verified Tab/Shift+Tab
move focus between its buttons as expected.

Every action here (Lock/Logout/Suspend/Reboot/Shutdown) is disruptive or
hard to reverse -- couldn't safely press Enter just to check where focus
landed. Used nwg-bar's own AT-SPI accessibility tree instead (it's
already registered on the bus) to read back which button reports itself
focused after each simulated Tab/Shift+Tab -- read-only, same mechanism
screen readers use, zero risk of triggering anything. Confirmed the full
cycle both directions with wraparound.

Found a real gap doing this: focus was genuinely moving the whole time,
but nothing was styled to show it -- a before/after screenshot diff read
zero changed pixels. Fixed by giving :focus the same treatment as :hover
on every per-action border rule. Re-verified: the same diff now reads
35936 changed pixels for one Tab press, and AT-SPI confirms the actually-
focused button matches the one that visibly glows.

## 2026-08-30 (power menu, corrected: color on the pill not the icon, glass+border per button, real CSS bug fixed)

Direct feedback right after the entry below: wrong layer for color
("by colors i don't mean those icons"), and the card was missing
glass/border on every button, not just the outer frame.

Reverted icons to plain stock appearance -- color now lives on the
button itself instead, mirroring waybar's own per-module coloring: a
low-opacity border tint per action, brighter plus a glow on hover, keyed
off :nth-child since nwg-bar gives buttons no name/class to target
directly. Gave every button its own resting glass pill too (waybar's
exact rgba/radius/border formula), not just on hover -- the outer card
already had glass+border, individual buttons didn't, which is almost
certainly what read as missing entirely.

Real bug hit along the way: the first attempt at this silently failed
to apply at all -- nwg-bar's own log said "style.css file erroneous...
using GTK styling", falling back to bare default chrome. Diagnosed with
GTK's own CssProvider parsing-error signal: a comment mentioning
"icons/*.svg" broke CSS's no-nested-comments rule (`/*` inside prose
closes early). Fixed the wording, re-verified zero parse errors before
trusting it. Verified live end to end: log confirms style actually
loads now, zero pixels match the old icon-fill colors, all five button
border colors present and distinct in the card region.

## 2026-08-30 (power menu icons: invisible colors fixed, meaningful per-action palette)

Asked for the nwg-bar power menu to show meaningful, colored icons,
Shutdown specifically looking like a real power button. First change on
`develop` after tagging v1.0.0.

Root cause: nwg-bar's stock icons (`/usr/share/nwg-bar/images/*.svg`)
each have a colored circle whose fill is silently disabled by an inline
`style="fill:none"` on the same element -- every action rendered as a
flat white ring with nothing behind it, not a size/shape issue. Suspend
and Shutdown also shared the exact same stock red, no distinction even
if the fill had worked.

Made local copies (`nwg-bar/.config/nwg-bar/icons/`, `bar.json`
repointed) since nwg-bar gives buttons no CSS class to color per-action
at the stylesheet layer -- removed the fill:none override, recolored
each to this desktop's own Catppuccin Mocha palette (Sapphire/lock,
Peach/logout, Teal/suspend, Yellow/reboot, Red/shutdown -- full mapping
in that directory's README). Glyph shapes untouched -- Shutdown was
already the correct ISO power/standby symbol, just needed its color
back. Verified by launching nwg-bar directly and reading the rendered
pixels back as ASCII art, not color-tolerance sampling.

## v1.0.0 -- 2026-08-30

First tagged release. Marks the point this repo switched from "dated
entries with no version boundaries" to a real `main`/`develop` branch model
with tagged releases (`docs/VERSIONING.md`) -- not a specific technical
milestone on its own, but the desktop was given a full, direct stability
pass before drawing this line, not just assumed stable:

- **Processes**: exactly one each of sway, waybar, mako, swaybg running,
  confirmed via `pgrep -x`/`pgrep -a` (not just "a" process existing --
  checked for duplicates/stray instances from the session's own testing).
- **systemd**: `systemctl --user list-units --failed` clean (one stale,
  harmless `mako.service` failure reset -- a disabled, package-provided
  unit unrelated to how this repo actually runs mako, killed as a side
  effect of live testing earlier the same session, not a real fault).
  `wallpaper.timer` active and correctly scheduled; `swayidle.service`
  correctly inactive because caffeine mode is currently on (state file
  present) -- confirmed intentional, not a fault, by reading
  `swayidle-startup.sh`'s own logic rather than assuming.
- **Config validity**: `makoctl reload`, `swaymsg reload`, and a manual
  brace/bracket balance check on `waybar/config` all clean.
- **Scripts**: every `.sh`/`.py` under `scripts/.local/bin/` and
  `sway/.config/sway/scripts/` executable, `bash -n`/`python3 -m py_compile`
  clean across all of them.
- **Disk/state hygiene**: wallpaper archive correctly capped at 60 files,
  20M total, no stale locks, notification-mode state file consistent with
  live `makoctl mode`.
- **git**: working tree clean, `main` up to date with `origin/main`.

## 2026-08-30 (volume icon, third pass: dropped the glow)

Asked directly, once the icon was genuinely rendering again: why the
glow, make it normal. Fair -- the text-shadow was added to make an
*invisible* icon more noticeable, back when the problem looked like
"too small" rather than "not rendering at all". Once the real cause
(waybar's broken format-icons threshold form, previous entry) was fixed
properly, the glow had nothing left to justify. Removed it --
#pulseaudio is back to a plain resting color like every other module.
Verified with the same ASCII-dump method as the previous entry: icon
still renders fine at 80%, just without the shadow now.

## 2026-08-30 (volume icon, second correction: a real waybar bug, verification method overhauled)

Reported again after the text-shadow fix: "only when its muted does it
show the icon" -- the icon was invisible at every regular volume level
the whole time, not just small. My previous two verification passes
(color-tolerance pixel matching, both times) missed this entirely --
worth stating plainly rather than letting a third wrong "verified"
claim stand.

Stopped trusting color-heuristic sampling and switched to dumping the
actual screenshot as luminance-thresholded ASCII art, reading the glyph
shapes directly like a person would look at the bar. Immediately showed
the real picture: nothing between the icon's space and the percent
digits at any regular volume level; a genuinely new glyph appearing only
when actually muted.

Root cause, isolated by testing one variable at a time: waybar's
format-icons threshold-object form ({"icon":...,"max":N}, added to give
0% its own icon) -- real and documented, straight from waybar's source
-- silently renders no icon at all for pulseaudio's regular format
string in this waybar build (v0.15.0), confirmed by reverting to a
plain array (icon reappeared) and reapplying the threshold form alone
(gone again). format-muted kept "working" the whole time because it
never used format-icons at all -- a fully hardcoded string, unaffected
by the bug, which is exactly what made it look like proof the feature
worked.

Fixed by not depending on the broken path: volume_osd.sh now sets the
real PulseAudio mute flag whenever a scroll/keypress lands exactly on
0%, clearing it the moment volume moves back up -- so format-muted (the
one path already proven correct) picks it up naturally. 0% and muted
really are the same silence to the ear, so this is also just a more
honest model of the actual state, not a workaround. Known gap: only
covers 0% reached through volume_osd.sh itself, not pavucontrol or other
external tools touching the sink directly.

## 2026-08-30 (volume icon correction: span-size broke it, text-shadow fixed it)

Reported right after the entry below: icon not visible at all, muted
icon + "Muted" text not on the same line. Both real, both caused by
that entry's inline-span approach.

Isolated the cause step by step rather than guessing: reverted the
per-icon Pango span first (confirmed the separate format-icons
threshold-object change was fine on its own, icon rendered small but
correctly). Tried a uniform font-size bump on the whole module instead
-- hit a second, different bug: at 15px the three volume-level glyphs
stopped rendering entirely (0 pixels), while the mute glyph and percent
digits kept working fine at the same size. Reproducible, isolated,
genuinely strange -- a real font/Pango rendering quirk, not chased
further blind. font-weight: 700 (already proven safe elsewhere in this
file) changed nothing for these glyphs -- no breakage, but no visible
difference either.

Landed on text-shadow -- same paint-only technique already proven safe
in this file (#custom-capslock.locked's glow), doesn't touch layout or
font rendering at all. Verified properly this time: matched for a
Maroon-ish hue rather than "anything non-background" (which the first
pass at this wrongly picked up backlight's own Yellow icon bleeding into
the same crop). Consistent ~12x9px glow at every volume level (vs
~4-5px bare), icon and text on the same y-range, and the glyphs actually
render.

## 2026-08-30 (volume icon: muted look at 0%, consistent visible size)

Two things reported as one: 0% volume didn't look muted (design opinion
given directly: it should -- 0% and actually-muted are both silent, no
reason to look different), and the icon in general is hard to notice at
low volumes.

Measured the actual problem before fixing it: cropped a real screenshot
to just the icon and found ~4x5px of ink at every volume level,
regardless of which of the three glyphs was showing -- the whole icon
was just small, not a per-level issue.

- 0% fix: waybar's format-icons supports {"icon","max"} threshold
  objects, not just an evenly-bucketed array (confirmed from waybar's
  own source, src/ALabel.cpp) -- gives 0% its own exact bucket instead
  of sharing one with everything up to 33%. Reuses format-muted's
  existing crossed-out glyph rather than adding a new one.
- size fix: wrapped {icon} in its own Pango span
  (<span size='16384'>{icon}</span>), sizing only the icon, not the
  percent text -- a *static* size baked into the format template, not a
  CSS font-size or a state-conditional one. This repo already hit the
  state-conditional failure mode once (bumping font-size on
  #custom-capslock.locked visibly popped the whole bar taller at
  runtime) -- avoided here since the span size never changes, so
  there's nothing to jump between.

Verified live: restarted waybar for real (SIGUSR2 confirmed a no-op in
the entry above), measured the icon bbox again -- now a consistent
20x9px at every volume level, versus ~4x5px before. Confirmed 0%
renders the reused mute glyph, true-mute still works, no bar-height
pop from the change.

## 2026-08-30 (workspace indicator follow-up: brighter numbers, real waybar-reload gap)

Reported right after the occupancy feature below: the occupied-but-
unfocused number was "slightly hard to notice". Clarified intent: number
color should say "window here, or this is where I am" without
distinguishing the two -- the underline alone confirms "this one is
current". Bumped occupied's color from translucent (0.7 alpha) to
solid, identical to `.focused` -- the two states now differ only by
font-weight (secondary cue) and the underline.

Found a real gap while re-verifying: `pkill -SIGUSR2 waybar`, used to
"reload" waybar for the first pass on this feature, actually does
nothing by default (checked waybar's own source -- no `on-sigusr2-action`
configured here, and no CSS file-watching either), so that earlier
verification may have been screenshotting a stale render that happened
to look right. Fixed by actually restarting waybar outright
(`sway/config`'s `exec waybar` isn't a supervised exec, so a plain kill
needed a manual relaunch) rather than trusting an unconfirmed signal.
Re-verified after the real restart at full bar height (41px): both
numbers solid Red equally, underline present only under the focused
workspace's full width, nothing under the merely-occupied one.

## 2026-08-30 (workspace indicator: occupancy shown separately from focus)

Asked for workspace numbers to show which workspaces hold a window, not
just the focused one -- focused keeps number color + underline, any
other occupied workspace gets number color only, no underline.

waybar's sway/workspaces module already computes this itself: `.empty`
is its own class (confirmed from waybar's own source), toggled live
whenever a workspace's nodes+floating_nodes are both empty -- no
polling or extra script needed. New rule:
`#workspaces button:not(.empty):not(.focused)`, colored the same Red as
`.focused` but translucent rather than solid -- one hue at two
strengths reads as "same kind of signal, different degree" rather than
a fourth unrelated color, and keeps the underline as the sole "current"
signal. Placed before the existing `:hover` rule so hovering an
occupied-but-unfocused workspace still shows hover's Lavender on the
specificity tie.

Verified live: two real workspaces existed, one focused-with-a-window,
one unfocused-with-a-window -- screenshotted the bar and found 42 pixels
of solid Red (focused) and 25 of the translucent-Red blend (occupied,
unfocused), confirming both states render distinctly.

## 2026-08-30 (notification toast icons round two: invisible symbolic icons)

Reported right after the icon-path fix below: the notification-history
copy action "does not show the clipboard icon only text". The icon-path
fix was real and needed, but only fixed *resolution* -- this is a
second, separate bug about *visibility*.

Root cause, found by reading the actual SVG: every `-symbolic` icon in
Papirus (plus several plain `actions`-category ones like `edit-copy`,
`audio-volume-high`, `media-record`) uses `fill:currentColor` with a
`#444444` dark-gray default, meant for light UI chrome -- on this
desktop's near-black notification background that's barely
distinguishable from the background itself. Confirmed directly: diffed
two real screenshots pixel-by-pixel in the icon's own region (one with
`edit-copy-symbolic`, one with a deliberately nonexistent icon as
control) -- 7114 pixels genuinely differed, so something *was* drawing,
just nothing anyone would notice.

Fix: swapped every affected icon across every script in this repo for
Papirus's `status`/`apps`-category equivalent instead -- those use real
hardcoded fill colors (`grep -c currentColor` == 0, checked per icon
before using it), same style Docker's icon already used successfully.
Two (`process-stop`, `media-record`) have no real-fill version anywhere
in Papirus -- swapped for the closest real concept instead
(`dialog-warning` for "cancelled", `audio-input-microphone` for
"recording"). Also switched every one of these to an absolute file path
rather than a bare name -- several names resolve to more than one file
across Papirus categories (one currentColor, one real-fill) and mako
picks by size match, not category, so a bare name can't guarantee which
one wins.

Verified live: fired the exact copy-notification call, found
617/413 pixels of the clipboard icon's own real fill colors
(`#e4e4e4`/`#d3d3d3`) in the icon region, 4194 pixels different from a
no-icon control in the same spot. Separately confirmed a critical-icon
swap (`dialog-error`) with 1082 pixels of its real red fill
(`#f44336`).

## 2026-08-30 (notification toast icons: real mako icon-path bug fixed)

Asked for every toast's title to show the associated tool's icon
(clipboard for copy events, Docker's icon for Docker, etc.) -- every
notify-send call in this repo already passes a correct icon name, so
dug into why none of them ever actually rendered.

Root cause: mako only searches `/usr/share/icons/hicolor` and
`/usr/share/pixmaps` by default and does no GTK-style theme inheritance
-- confirmed directly with `find` that not one icon name used anywhere
in this repo (`docker-desktop`, `edit-copy-symbolic`,
`dialog-error-symbolic`, etc.) exists under `hicolor`; they all live
under the actual active theme, Papirus-Dark, which is itself nearly
empty and inherits from Papirus/breeze-dark in a way mako doesn't
follow. Every notification's icon was silently failing to resolve, full
stop, independent of how correct the icon name was.

Fix: `icon-path=/usr/share/icons/Papirus-Dark:/usr/share/icons/Papirus:
/usr/share/icons/Adwaita` in `mako/config` -- one line, covers every
icon in the repo since all of them already resolve under Papirus
(confirmed with `find` before committing to it). Verified live:
`docker-desktop` icon fired after `makoctl reload`, screenshotted,
716 pixels of Docker's exact brand blue found in the notification region
-- 0 in a negative-control test with a deliberately nonexistent icon
name, confirming the render is real and the test methodology holds.

## 2026-08-30 (notification bell: distinct icons back, alongside color)

Second follow-up in the same session: after dropping to one shared
bell glyph with color-only mode signal, asked to bring back distinct
icons per mode too, on top of the color (not instead of it).

Three bell-family glyphs, not the original mismatched set: `fa-bell`
(normal), `fa-bell-slash` (silent), `md-bell-sleep` (dnd -- a bell with
"zzz", replacing the original `md-minus-circle`, which wasn't a bell at
all and read as an unrelated icon rather than "the bell, in a different
state"). All three confirmed present in the installed Nerd Font via
`fc-list` before use. Hit the session's recurring PUA-glyph-transport-
corruption bug again writing these -- caught and fixed the usual way
(patch via Python `chr()`, verify by reading back `hex(ord(ch))`).

## 2026-08-30 (notification bell: one glyph, color-only mode signal)

Follow-up to the three-mode notification feature above. Asked for
white-only bell icons, then reconsidered mid-request and asked for
color instead, kept clear of the clock's own colors right next to it.

Dropped the three different glyphs (`fa-bell`/`fa-bell-slash`/
`md-minus-circle`) for a single `fa-bell` shared by all three modes --
color is now the only thing distinguishing normal/silent/dnd, kept from
the same three colors already in place (Lavender/dim gray/Red).
Confirmed with an exact-pixel-color screenshot count per mode that each
mode's own color actually dominates the bar while it's active, and that
none of the three share a single exact pixel match with `#clock`'s Blue
(time) or Maroon (date) in any mode -- not just eyeballed as "looks
different enough".

## 2026-08-30 (three notification modes: normal/silent/dnd)

Asked for three notification modes -- normal (popup + sound), silent
(popup, no sound), dnd (neither, but still logged to history) -- a
pleasant sound, a mode-dependent waybar bell icon, and both keybindings
and scroll for switching, "soft and flawless".

Built entirely on mako's own native mode system (`makoctl mode -s
name` + `[mode=name]` config sections) rather than anything custom
-- `invisible=1` suppresses the popup without touching history, exactly
what "dnd" needed. Picked
`/usr/share/sounds/freedesktop/stereo/message.oga` for the sound (the
shortest of the plausible freedesktop chimes by actual `ffprobe`
duration, not a filename guess, and the same file mako's own docs use
as their `on-notify` example) via `on-notify=exec paplay file`.

Three real bugs found by testing, not assumed:

- A global option placed after a `[section]` header silently scopes to
  that section only -- the sound line, first placed after
  `[urgency=high]`, only ever fired for high-urgency notifications.
  Moved above any section header.
- `invisible=1` does not also suppress `on-notify` -- `dnd` mode still
  played the sound until `on-notify=none` was added there too
  (confirmed with a marker-file side effect, decoupled from timing-
  sensitive audio playback). `on-notify=` (empty) is a hard parse error;
  `none` is the documented no-op value.
- mako's active mode resets to its own built-in "default" on every
  daemon restart, with nothing persisting it -- confirmed by killing and
  restarting mako mid-test. Fixed the same way `caffeine-toggle.sh`
  already handles this exact shape of problem: a state file
  (`~/.local/state/notification-mode/current`) plus a startup script
  (`notification-mode-restore.sh`) run after `exec mako` in
  `sway/config`, with the same bounded-retry pattern already used
  elsewhere for daemon-not-ready-yet races.

Switching: `notification-mode.sh normal|silent|dnd|next|prev`,
wired to `$mod+Ctrl+n/s/d` (direct jump), `$mod+n` and the waybar bell's
scroll wheel (cycle). The waybar `custom/notifications` module also
picked up a `"signal": 8` so `pkill -RTMIN+8 waybar` gives an instant
icon/color refresh on switch instead of waiting out the module's normal
poll interval -- confirmed via a screenshot taken immediately after a
keybinding switch, already showing the new color.

Not independently verified: the scroll-wheel wiring itself, same
`ydotool` absolute-mouse-calibration gap disclosed for
`notification-history.py`'s click handler last entry. The `next`/`prev`
cycling logic it calls is fully verified directly (both directions,
correct wraparound); the scroll binding calls the identical script the
verified keybindings call.

## 2026-08-30 (notification-history.py: new feature, plus a real docker-picker.py icon bug)

Asked for a real docker-branded icon on Docker notifications (reported
directly: "only has the docker name in it not the icon of it") and a
notification history viewer (waybar bell left of the clock, newest
first, full details).

Fixed `docker-picker.py`'s `notify()`: was `utilities-terminal` (a
generic terminal glyph, no connection to Docker) for its non-critical
case. Now `docker-desktop`, a real icon Papirus ships -- confirmed it
actually resolves via GTK's own icon theme lookup before using it, not
assumed from the filename.

`notification-history.py`: mako already has a real history buffer, just
needed `history=1`/`max-history=200` turned on (`mako/config`, off by
default). Two real bugs found and fixed while building this: mako's own
`makoctl history -j` ordering isn't reliable (one call came back
newest-first, a later one oldest-first) -- now explicitly sorts on `id`
descending rather than trusting it. And wofi's dmenu input splits on
newline into *separate entries* -- an embedded `\n` between a
notification's summary and body silently produced two unrelated dmenu
items instead of one two-line one, confirmed by testing the actual
selection round-trip. Fixed by keeping one line per entry (summary and
body joined with a separator, same pattern as `docker-picker.py`'s own
info rows) -- long ones still wrap naturally within that one entry.

"Shows full details on focus" isn't architecturally available in wofi's
dmenu mode (no focus-change hook exists) -- confirmed rather than
assumed, and built the honest equivalent instead: every entry already
shows its full summary and body up front. Selecting one copies it to the
clipboard.

Added `$mod+Shift+n`, matching every other waybar-click picker's keyboard
path, verified live via a real keypress. The waybar on-click itself
wasn't independently re-verified with a real mouse click this pass --
disclosed rather than assumed: `ydotool`'s absolute positioning has an
unmet calibration requirement in this environment, and a pixel-sampled
click reliably landed on a different module instead. It uses the
identical JSON pattern as every other already-verified picker, but that's
inference from precedent, not an independent click test. See
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full writeup.

## 2026-08-30 (Zen Browser confirmed not reacting to the portal signal -- fixed in its profile)

Reported Zen still stayed dark after the packages were actually
installed. Zen was genuinely running, so this got a direct answer:
screenshotted the desktop and pixel-sampled Zen's own toolbar/chrome
area, found it consistently near-black while `dconf read color-scheme`
reported `prefer-light` at that exact moment -- first-hand confirmation,
not just trusting the report.

Traced it to `widget.use-xdg-desktop-portal.settings`, defaulting to `2`
(auto-detect: GTK + Wayland + portal available). Every one of those
conditions is genuinely true here, but it evidently wasn't resolving to
"use it" in this Zen build. Fixed directly in Zen's actual active profile
(found via its `lock` file pointing at the real running PID, not
guessed): `user_pref("widget.use-xdg-desktop-portal.settings", 1);` in
`user.js`, forcing the portal on rather than relying on auto-detection.

Deliberately not added to this repo -- Firefox/Zen profile directory
names are randomly generated per install, not a stable path any stow
package could target. This fix lives only in that profile on this
machine; a fresh install or new profile would need it reapplied. Needs a
Zen restart to take effect (`user.js` is only read at startup) -- not
restarted automatically here, since closing someone's browser out from
under their open tabs isn't this repo's call to make. See
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full trace.

## 2026-08-30 (theme-toggle.sh: real bug found -- was writing theme names that don't exist yet)

Reported the toggle fires notifications but Zen Browser (set to follow
system theme) never actually switched to light. Verified every layer of
the mechanism directly rather than guessing: `dconf write` genuinely
changes the value; the XDG portal's `Settings.Read`
(`org.freedesktop.appearance`/`color-scheme`) reflects it immediately,
queried directly via `gdbus call`; and -- the layer that actually matters
for a live update with no restart -- the portal genuinely **emits a
`SettingChanged` signal** with the correct new value on both the legacy
and current namespaces, confirmed by monitoring the session bus with
`gdbus monitor` while triggering the toggle. All three layers check out.

The real bug: `catppuccin-gtk-theme-latte`/`papirus-icon-theme`/
`papirus-folders-catppuccin-git` were added to `packages/` when this
toggle was built, but never actually installed (`pacman -Q` fails for
all three -- the handed-off install command hadn't been run yet).
`theme-toggle.sh` was writing `gtk-theme`/`icon-theme` dconf keys
pointing at those names regardless, and a theme name that doesn't
resolve to anything installed fails silently -- apps just keep rendering
whatever they last loaded, indistinguishable from the toggle doing
nothing.

Fixed: now checks `/usr/share/themes/name`/`/usr/share/icons/name`
before writing either key, skips it (leaving the previous working value)
if missing, and notifies clearly naming what's not installed instead of
pretending it applied. `color-scheme` always writes regardless -- no
file dependency, and it's the one signal Firefox/Zen actually need for
their own dark/light CSS, since they don't render via system GTK theme
files the way a native GTK app does. Verified the fix directly with the
packages still missing: color-scheme and the already-installed dark GTK
theme switched correctly, the not-yet-installed light theme/icon-theme
were left alone rather than pointed at nothing.

Confirmed working but outside this repo's reach: whether an app
subscribes to the portal signal at all is up to that app. Firefox-based
browsers have a `widget.use-xdg-desktop-portal.settings` preference
(`about:config`) gating this -- worth checking there if a browser still
doesn't react after this fix. See
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full verification
trail.

## 2026-08-30 (incident: stow symlinks broken desktop-wide, recovered clean; docker gets a keybinding)

Reported the docker waybar click had stopped working, and asked for a
keybinding matching the other pickers. Chasing the click found something
much bigger: `~/.config/waybar/config`, both wofi files, sway, mako,
nwg-bar, kitty, tmux, every tracked `nvim`/`zed` file, and
`~/.config/systemd/user/tmux.service` had all silently stopped being
symlinks -- real disconnected files instead, `tmux.service` missing
outright (the exact symlink fixed in an earlier pass, broken again).
Almost certainly a well-known dotfiles-via-symlink gotcha, not specific
to this repo: any tool that saves "atomically" (write-temp-then-rename)
replaces a symlink with a real file the instant something saves a
symlinked config directly rather than through the repo path -- explains
why files this session never touched (`nvim`, `zed`) were affected too.

Checked before fixing anything: every affected file was content-identical
to its repo counterpart, safe to just re-link. A second, more serious
mistake happened while fixing it, disclosed in full: tried to fix several
packages at once with one combined `stow -R` call, which **deleted the
repository's own source files** for all of them (confirmed via `git
status` showing 32 files deleted in the working tree) -- GNU Stow's
directory-folding logic behaving unpredictably when several targets are
simultaneously in an inconsistent state within one combined restow.
**No data was lost** -- git history was untouched throughout, `git
restore .` recovered everything in one command, verified by checking
actual file content afterward (not just a clean `git status`). Fixed
properly the second time, one package at a time with verification after
each. Final state confirmed three ways: every `~/.config/pkg` is a real
symlink, `git status` clean, `stow -n` (dry-run) across every package
reports zero pending actions.

With everything reconnected, the docker click started working
immediately. Added `$mod+Shift+d` (`sway/config`) too, matching the exact
convention already used for Wi-Fi/Bluetooth -- `docker-picker.py` had
been waybar-click-only, the same gap those two had before their own
keybindings. Picked up by `keybind-search.py` automatically. See
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full incident
writeup and the lesson worth keeping in mind going forward.

## 2026-08-30 (docker-picker.py: tree-connector prefix so multiple containers don't blur together)

Asked whether multiple running containers would get confusing in a flat
list. Tested directly rather than reasoning about it in the abstract:
started two real containers (postgres, pgadmin) and generated the actual
menu -- 8 rows total, each container's 2 action rows sitting right below
its info row. Every action row already includes the full container name
("Restart postgres", not just "Restart"), so there's no real *ambiguity*
even out of context, and fuzzy-typing a container name already narrows
the list to just its 3 relevant rows -- but visually scanning a longer
list with several containers running could still blur which action
belongs to which container above it.

Added a `└─` tree-connector prefix to both action rows, so the
info-row-to-action relationship reads at a glance instead of requiring
you to read every line's full text to work it out. Verified by
regenerating the real menu with two containers running and confirming
each container's block reads as a clear group. Restored both test
containers to stopped afterward, matching the state they were in before.

## 2026-08-30 (docker waybar module: nwg-bar's static menu replaced with a real picker)

Asked to improve the docker waybar module -- clicking it opened an
nwg-bar modal (Stats / Stop All) with no visibility into what's actually
running, "of really no use". Same architectural fix already applied to
Wi-Fi and Bluetooth: nwg-bar can only render static buttons from a fixed
JSON file, no dynamic content at all, so `scripts/.local/bin/
docker-picker.py` replaces it with the same wofi `--dmenu` picker
approach.

Per running container: one Sky info row (name, image, status, ports --
view-only, selecting it just re-shows the same info, never destructive)
plus two action rows, Peach "Restart" and Red "Stop" -- two different
colors rather than one shared "command" hue, since stop and restart have
a real severity difference worth signaling on sight. "Open docker stats"
and "Stop all containers" stay available as top-level shortcuts either
way. Verified the actual actions work, not just that the menu renders:
started a real container, restarted it through the picker and confirmed
via `docker ps` its uptime genuinely reset, stopped it the same way and
confirmed via `docker ps -a` it exited -- left the system in the same
all-stopped state it was in before testing.

Removed the now-superseded `nwg-bar/.config/nwg-bar/docker.json` and
`scripts/.local/bin/docker-stop-all.sh` (docker-picker.py's own "Stop all
containers" replaces it) after confirming zero remaining references.

## 2026-08-30 (system-wide dark mode confirmed + waybar toggle + Papirus icon pack)

Asked to make sure dark mode is the default everywhere, add a waybar
toggle, and add a well-regarded icon pack. Dark mode itself was already
mostly in place (`gtk-application-prefer-dark-theme=1`, dconf
`color-scheme=prefer-dark` from an earlier `install.sh` pass) -- the real
gaps were no icon theme ever being set, and no way to switch modes
without hand-typed `dconf write` commands.

Added `papirus-icon-theme` (official `extra` repo -- the most widely-used
general-purpose Linux icon theme) + `papirus-folders-catppuccin-git` to
recolor its folders to this desktop's existing Mauve accent. Verified the
real AUR package name first -- an initial guess doesn't exist on the AUR
at all, found by querying the AUR RPC API directly rather than trusting
memory; the real package is maintained by the official `catppuccin` AUR
account. Also confirmed (by reading its own source) that
`papirus-folders`'s color-switch needs root *every single run*, so
folder recoloring happens once for both palettes in `install.sh` (where
`sudo` is already in use), never at runtime. Added
`catppuccin-gtk-theme-latte` too -- the light counterpart to the
already-installed `-mocha` package, without which the toggle would have
nothing real to switch to.

New waybar `custom/theme` module (left of the wallpaper button):
`theme-status.sh` + `theme-toggle.sh`, pure `dconf` reads/writes, no
state file (dconf already persists on its own). Verified the actual
toggle end-to-end: ran it, confirmed via `dconf read` that
color-scheme/gtk-theme/icon-theme all flipped, screenshotted and found
the waybar icon's color genuinely changed (Sapphire moon -> Yellow sun),
toggled back, left the system in dark mode afterward.

Scope stated plainly: this covers every app that reads the standard
GNOME/GTK dconf keys (file managers, browser GTK chrome, most GTK3/GTK4
apps) -- the actual mechanism behind "apps detect OS dark mode." Does
**not** touch this desktop's own hand-built waybar/wofi/mako/sway
styling, a deliberate scope decision, not an oversight. Qt theming
(qt6ct) left unconfigured -- no actual Qt GUI app in this setup to verify
against (`beekeeper-studio-bin`/`bruno-bin` are both Electron), disclosed
as a real gap rather than blind-configured. See
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full writeup.

## 2026-08-30 (wofi text readability: two dead ends, then the real fix)

Asked again to make text more readable ("black instead of white") after
the previous pass found the visible white patch was actually icon pixels,
not text. This time it genuinely was `#text`. Two direct attempts failed
before finding the real cause, both disclosed rather than silently
discarded: literal black text measurably backfired (this window's own
base tint is already near-black, so near-black text has ~zero contrast
against *it*, confirmed by screenshot); a subtitle-style dark outline
around bright text (the actual standard fix for this exact problem)
didn't work either because `text-shadow` parses without error in this
GTK/wofi build but doesn't render at all (confirmed with a stress test:
zero dark pixels anywhere when an outline should have produced plenty).

Real fix: raised window background opacity `0.62` -> `0.85` (less of the
blurred wallpaper's brightness variance can bleed through and wash out
text, without removing the blur itself) and text color `#A6ADC8` ->
`#CDD6F4` (Catppuccin "Text", same bright value mako already uses) for
extra margin. Real, disclosed tradeoff: less see-through glass than
before. See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md).

## 2026-08-30 (app launcher: icon/name gap fixed; the "white" turned out to be real icon pixels)

Asked for a gap between the app icon and name (too close), and for the
color to be black instead of white. Gap: `#img` had zero spacing before
this, `margin-right: 10px` fixes it (confirmed `#img` is a real CSS node
by testing a temporary bright background first, not assumed).

The "white" investigation is worth recording since it looked like a bug
at first and wasn't one: found a near-white patch, assumed unstyled
`#text`, tested with `!important` (would beat any competing rule) and a
bare `label {}` type selector -- neither had any effect. Isolated the
patch by shape/position instead of guessing more selectors: it's real app
icon pixel data, not text -- raster icons aren't recolorable by CSS
`color` at all. Gave `#img` a dark rounded backing instead
(`rgba(17,17,27,0.5)`, matching how GNOME Activities/macOS Spotlight
handle the same problem), which helps icons with real transparency but
can't repaint pixels an icon already drew opaque -- disclosed as a real,
partial fix (near-white pixel count: 206 before, 209 after, i.e.
unchanged for opaque-background icons) rather than claimed as fully
solved. See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md).

## 2026-08-30 (wofi color-palette consistency audit: one bug fixed, one gap filled)

Audited every wofi-invoking script for palette consistency plus a general
bug/improvement look. Most already matched (`wifi-picker.py`/`bluetooth-
picker.py` already share the exact Sky/Teal/Peach system and wofi's own
`#313244` surface color). Two real fixes:

- `bluetooth-picker.py`'s "Enable Bluetooth" entry had a hardcoded
  `#FAB387` span instead of reading `CATEGORY_COLORS["command"]` -- same
  value, but a second copy that would silently drift if the palette ever
  changed. Fixed to read from the shared dict.
- `keybind-search.py` had zero color-coding despite having two real
  categories (Sway/Tmux) to distinguish -- the one wofi popup in this
  desktop without it. Added Sky/Teal source-tag coloring (same hues as
  the other pickers) plus Peach for the `[scope]` suffix. Verified this
  doesn't break `--matching fuzzy` (the one flag none of the other
  pickers use) with a controlled test: piped markup-containing entries
  into wofi directly, searched a query that only matches one entry's
  visible text, confirmed via the actual selected output that fuzzy
  matching operates on rendered text, not the raw `span` tags.

See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full writeup.

## 2026-08-30 (keybind-search.py: truncate descriptions, fixing right-side overflow)

Reported the keybind search popup's right side overflows. Real cause: a
couple of the sway descriptions built by this tool are enormous -- the
exit-sway confirmation's swaynag message came to 243 characters,
~1750px at this font, well past the 1152px (60%) window. wofi has no
ellipsize/wrap control exposed for `--dmenu` entries (checked `--help`
and the binary's own exported symbols). Truncates in the script itself
now (`MAX_DESC_LEN = 78`, appends `…`) -- longest entry after the fix is
123 chars, was 243. Verified by pixel-checking the popup's right edge in
a screenshot: nothing beyond background level 2px past the window
boundary. See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md).

## 2026-08-30 (wofi: fixed -- left border was invisible on every entry, always)

Reported left/right edges of rows/cells weren't visible properly. Real
bug: an earlier revision force-set `border-left: 2px solid transparent`
on every entry (reserving space for a selected-state accent bar without a
layout jump), which made the left edge invisible at rest on *every*
entry, not just unselected ones -- in the grid, one cell's visible right
border next to the next cell's invisible left border read as a broken,
asymmetric gutter. Fixed by dropping the override and keeping border
width constant (1px) in every state, differentiating selected by color
alone (`#CBA6F7`, full strength) instead of width -- simpler than what it
replaced, and needs no layout-jump guard since nothing changes size.
Verified by comparing a cell's right border against its neighbor's left
border pixel-for-pixel: now symmetric, not just present.

## 2026-08-30 (wofi: real gutters between entries, for every wofi tool)

wofi has no dedicated row/column-spacing option, so this is `margin: 5px`
on `#entry` itself -- the standard GTK-CSS way to create gaps between
FlowBox children. Shows up as real gutters in the app launcher's grid and
as breathing room between rows in every other wofi tool's list, since
they all share the one `style.css`. Verified with the same real-keypress
method the app-launcher-grid bug required (`ydotool`-simulated `$mod+d`
and `$mod+Shift+w`, not a manual shell reproduction): confirmed the grid
still fits 4 real columns with the new margin, and a real ~11px gap now
exists between list rows.

## 2026-08-30 (the real bug: a bare comma inside exec, silently dropping --columns 4)

Reported a second time that `$mod+d` still showed a single column. Every
prior check had tested the wofi command directly in a plain background
shell, which never goes through sway's own `exec` parsing at all -- the
real `$mod+d` keybinding does, and had never actually been tested that
way. Simulated a genuine keypress with `ydotool` (kernel-level input
injection, not a manual reproduction) and compared the actual running
process's command line against what was configured: real presses were
launching `wofi --show drun` -- no `--columns 4` at all.

Root cause: sway's config syntax uses a bare comma to chain multiple
commands on one `bindsym` line, and `exec`'s argument isn't exempt --
`wofi --show drun,run --columns 4` was being silently truncated to `wofi
--show drun` by sway itself before wofi ever saw it, dropping `--columns 4`
along with everything after the comma. This is exactly why the fix looked
correct at every prior check and still didn't work: the flag never reached
wofi in the first place, so no CSS/width change could have fixed it.

Fixed by dropping `",run"` from `$menu` -- `--show drun` alone has no
comma to trip sway's parser. "run" mode (arbitrary `$PATH` executable by
typed name) wasn't part of what was asked for anyway. Reverified with the
same real-keypress method, twice: `$mod+d` now genuinely launches `wofi
--show drun --columns 4`.

Also moved `width=60%` into the shared `wofi/config` per request (every
wofi popup in this desktop, not just two of them) -- removed the
now-redundant `--width 60%` that had been repeated on both `$menu` and
`keybind-search.py`'s own invocation, so there's exactly one place
controlling it. See
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full writeup,
including the general lesson: testing a command directly is not proof the
*same* command works when run through `exec` from a keybinding.

## 2026-08-30 (fix: app launcher grid wasn't actually 4 columns; entry borders were too faint)

Reported the app launcher still showed a single column. The earlier
verification pass was genuinely wrong: checked for "content blocks with
gaps" in a screenshot and called it done, but never counted actual
columns. Redid it properly (clustering content by x-position per row) and
found the real bug -- at the shared config's 600px default width,
`--columns 4` only ever produced 2 real columns, since real app names
("Beekeeper Studio") are wide enough that GTK's column count is a ceiling
that width constrains, not a forced number. Fixed by widening the
launcher specifically (`--width 60%`, only on `sway/config`'s `$menu`, not
the shared `wofi/config`) -- reverified with the same clustering check and
found 4 genuine, evenly-spaced columns this time.

Also added a real border to every entry, not just the existing left
accent bar on selection -- asked for so grid rows read as distinct tiles.
Same lesson repeated: first attempt (12% alpha) parsed cleanly but was
nearly invisible once actually screenshotted, not "properly aesthetic" as
asked just technically present. Raised to 28% at rest / 35% hover / 45%
selected, confirmed this time by finding a real brightness jump at each
entry's border row in a screenshot rather than trusting the CSS had no
syntax errors as proof it looked right.

## 2026-08-30 (wifi/bluetooth pickers get keybindings; keybind search resized; app launcher grid)

Three follow-ups to the wofi glass work above:

- `$mod+Shift+w` (Wi-Fi picker) and `$mod+Shift+b` (Bluetooth picker) --
  both scripts already existed and worked fine, just had zero keyboard
  path, waybar-click-only. Automatically shows up in `keybind-search.py`
  with no extra work (the whole point of reading live config), but hit
  the same multi-line-comment gotcha its own entry did earlier -- fixed
  the same way, clean one-line description directly above each `bindsym`.
- `keybind-search.py`'s wofi popup: `--width 60%` (percentage width is
  real, confirmed via `swaymsg -t get_outputs` echoing back the literal
  pixel math, 1152 on this 1920px output) and `--lines 15` -> `12`
  (measured extent 647px -> 536px tall, ~17% shorter).
- `$mod+d`'s app launcher: `--columns 4`, added only to `sway/config`'s
  `$menu` variable, not the shared `wofi/config` -- every other
  wofi-backed tool in this desktop is a single-column list and a grid
  would break it. Confirmed live that wofi's grid genuinely reads as
  uneven/organic (GtkFlowBox sizes each entry to its own content, not a
  fixed cell) rather than a uniform card grid, by screenshotting and
  checking for real gaps between discrete content blocks at multiple row
  heights.

See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full writeup.

## 2026-08-30 (wofi: real glass -- compositor blur, not just a tinted box)

Asked to make wofi look more "glass", better UI/UX generally. Recognized
first that a semi-transparent `background-color` alone (0.95 alpha before
this, basically opaque) was never going to read as real glass, and that
GTK3's CSS engine has no `backdrop-filter` -- that's not achievable in
wofi's own stylesheet at all. The actual fix: this desktop's own sway build
is SwayFX (`scenefx0.4`, already in `packages/aur.txt`, already used for
window shadows/corner-radius), which supports real compositor-level blur
on specific layer-shell surfaces by namespace -- just never wired to wofi.
Confirmed wofi's real namespace live (`swaymsg -t get_outputs` while it was
open) rather than assumed, added `layer_effects "wofi" { blur enable;
blur_xray enable; corner_radius 16; shadows enable; }` to `sway/config`.
Verified it's actually applied two ways: the compositor's own IPC echoes
back `"blur": true`, and a direct pixel test found the screen region behind
an (temporarily near-transparent, for testing) wofi window rendered 4x
smoother than the same region without it open.

With real blur behind it, rebuilt `wofi/style.css` to let it show through
instead of hiding it: background alpha 0.95 -> 0.62, a faint top-edge sheen
gradient (the light-catching highlight a real glass panel shows), a
brighter hairline border on the search input than the outer window so it
reads as sitting closer to you than the glass pane behind it, and a
properly restyled scrollbar (was completely unstyled GTK-default light
gray before -- about as glass-breaking a seam as it gets). Also real UX
gaps, not just look: `#entry:hover` didn't exist at all before (zero mouse
feedback, only keyboard `:selected`), and selection gained a left accent
bar alongside its existing background wash. `wofi/config`'s `image_size`
24 -> 32 for better icon hierarchy in `drun`. Every wofi-backed tool in
this desktop (launcher, wifi/bluetooth pickers, calculator, emoji picker,
cliphist, networkmanager-dmenu) shares this one stylesheet, so all of them
get this at once. Tested both `--show drun` and `--show dmenu` directly,
checked stderr for CSS parse warnings on each (none) before trusting any
of it. See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full
writeup.

## 2026-08-30 (notification beautification: real icons on every notify-send call)

Asked to make notifications more aesthetic, specifically with icons for
whatever triggered them. Audited every `notify-send` call in the repo
(`grep -rn notify-send scripts/ sway/`) -- several already had one (docker,
caffeine, the wallpaper/screenshot success cases use the actual resulting
image), most didn't, including two that fire constantly: volume and
brightness OSDs had no icon at all.

Added a real freedesktop icon-theme name to every remaining call, each
confirmed present in the actually-installed icon theme first (only
`adwaita-icon-theme`/`hicolor-icon-theme` are installed here -- no
Papirus/Catppuccin icon pack, so stuck to what's real rather than assuming
a name exists). Volume got the same "tiered by actual state" treatment as
waybar's battery icons (`audio-volume-{muted,low,medium,high}-symbolic`
by percentage) instead of one static glyph; also dropped a redundant inline
Nerd Font mute glyph from the notification body now that a real icon
carries that signal. Bluetooth's icon follows urgency (error vs. active).
Wallpaper's fallback/failure notifications now visually distinguish soft
warnings from hard failures, matching their actual urgency levels which
were already different but only readable in the text before.

`mako/.config/mako/config` got `max-icon-size=48` + `icon-border-radius=8`
to match the rounded-pill look used everywhere else in this desktop --
mako's icons render sharp-cornered at native size by default otherwise.

Verified live, not just by reading mako's docs: fired real test
notifications after each change, screenshotted, and confirmed real
non-background pixel content actually appears in the icon's expected
position -- an icon name that fails theme lookup fails silently (blank
space, no error), which is exactly the kind of thing that looks fine in
the config file and wrong on screen. See
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full icon-by-icon
breakdown.

## 2026-08-30 (new feature: fuzzy keybinding search, `$mod+Shift+slash`)

Asked for a wofi popup to fuzzy-search every keybinding on the system (sway +
tmux, deliberately excluding Neovim -- it already has its own keymap search)
by name/keyword, case-insensitive.

`scripts/.local/bin/keybind-search.py`, bound to `$mod+Shift+slash` (matches
the near-universal ? / Ctrl+/ "show shortcuts" convention -- Slack, Discord,
GitHub, GNOME). Both sources are re-parsed from the real live config on every
run rather than a separate hand-maintained list -- picked this over the
alternative specifically because a second list is exactly the kind of thing
that quietly drifts out of sync with reality, the same failure mode as the
TPM plugin-path split found in an earlier audit pass. See
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full design writeup,
including two real parsing bugs found and fixed by checking actual command
output instead of trusting the documented format (tmux's `-N` compact view
mislabeling root-table binds as needing the prefix; an early version's
custom-note lookup bleeding a prefix-table note into an unrelated same-letter
copy-mode binding), a fuzzy-search gap fixed along the way (bare-comment
descriptions like "Switch to workspace" couldn't match a query typed as
"workspace 1" since the "1" only existed *before* the word in that entry --
now every entry appends its actual command for exactly this reason), and why
the final `wl-copy` call is a detached `Popen` rather than `subprocess.run`
(confirmed directly: wl-copy sets the clipboard instantly but the process
itself lingers afterward by design, to keep serving the selection -- waiting
on it would hang the script pointlessly after every use).

Gave tmux.conf's own custom binds real `-N` notes as part of this (was `bind
s display-popup ...`, now `bind -N "Fuzzy-find and switch tmux session" s
...`) -- a genuine side benefit, not just plumbing for this script: tmux's
own `prefix + ?` (list key bindings) now describes this repo's custom binds
too, not just its stock ones.

Also fixed, unrelated but found along the way while testing: this repo's
`~/.local/bin/wl-paste --type text --watch cliphist store` background
watcher had been killed (by an earlier debugging step in this same session,
chasing what turned out to be the wl-copy lingering-process behavior above,
not a real bug) and not restarted -- caught and fixed immediately, since it's
a real, already-established feature ($mod+m clipboard history) this
shouldn't have been left broken.

## 2026-08-29 (full repo audit: tmux plugin path split fixed)

Broadened the previous audit to the whole repo. First finding: `tmux/.config/
tmux/plugins/` was sitting untracked in the repo tree (`tmux-continuum`,
`tmux-resurrect`, and a second copy of `tpm`, each with their own nested `.git`
dirs) even though `install.sh` clones TPM to `~/.tmux/plugins/tpm` and nothing
in this repo ever mentions `~/.config/tmux/plugins/`. Almost deleted it outright
as accidental vendored content, matching the `lock.sh` pattern from the previous
audit -- caught the mistake by tracing *why* `install_plugins.sh` reported
"Already installed" for plugins that didn't exist at `~/.tmux/plugins/`: TPM's
own bootstrap script auto-redirects `TMUX_PLUGIN_MANAGER_PATH` to `~/.config/
tmux/plugins/` whenever it detects an XDG-style `tmux.conf` -- which this repo's
stow layout always produces. The content was real and live (`tmux.service`'s
`ExecStop` was already correctly pointing at it), not dead code.

Fixed at the source instead of papering over it: pinned `TMUX_PLUGIN_MANAGER_PATH`
explicitly in `tmux.conf` (TPM's own documented override, placed before the
`@plugin` lines) to `~/.tmux/plugins/`, migrated the real `tmux-resurrect`/
`tmux-continuum` content there, discarded the redundant duplicate `tpm` clone
(the real one already lives at `~/.tmux/plugins/tpm`), removed the now-empty
`tmux/.config/tmux/plugins/` from the repo, and updated `systemd/.config/
systemd/user/tmux.service`'s `ExecStop` path to match. Verified with a real
tmux session: `TMUX_PLUGIN_MANAGER_PATH` resolves correctly, `install_plugins.sh`
finds all three plugins in the new location without re-cloning, and
`tmux-resurrect`'s `save.sh` runs cleanly from it. See
[`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for the full writeup.

## 2026-08-30 (network speed indicator: real bug found in how I'd been "verifying" it)

Reported the previous pass's 160px change hadn't actually changed anything visible.
Investigated rather than re-guessing a number, and found a real process bug in my
own verification, not just the CSS: **waybar had been running the same PID since
23:27 the entire time** -- every earlier "reloaded live, same PID, no crash" claim
in this session's changelog was actually confirming the *opposite* of what it
said. Waybar does not hot-reload config/style.css from a file-watcher (that was
an unverified assumption, stated as fact); it needs an actual process restart.
Every style/font/padding change from the last two passes had been sitting correct
in the files but never live on screen until now.

With that fixed (`pkill waybar` + relaunch, confirmed via a fresh PID each time),
re-measured the network speed module for real instead of estimating: temporarily
forced its format to a literal `123.12KB` on both sides (the exact worst case
asked for), screenshotted, and located the true rendered bounds by color-matching
the format string's own Green (`#A6E3A1`)/Peach (`#FAB387`) span colors pixel-by-
pixel rather than eyeballing -- download span 386-454px, upload span 470-538px,
153px of real content between them. With the shared 12px/side padding this
module's id also picks up, natural pill width at that exact worst case is
12+153+12 = **177px** -- bigger than the previous 160px guess, meaning 160 was
actually too narrow for "123.12" on both sides, not too generous.

Set `min-width: 177px` -- fits the stated worst case exactly, no slack beyond it.
Re-measured current *real* traffic the same way afterward: 124px of content right
now (148px natural width), meaning there will still be visible empty space during
normal/light traffic, since a fixed min-width is a floor that can't shrink below
itself -- that's what reads as "too much padding" day-to-day, and it's the
necessary cost of the pill never growing/jittering when traffic actually reaches
three-digit KB values on both sides, which was the explicit requirement. Flagged
this trade-off directly rather than picking a number that quietly abandoned one
side of the request.

## 2026-08-30 (network speed indicator narrowed to match the new smaller font)

`#network.speed, #network-speed`'s `min-width: 200px` -> `160px`. That value was
originally set by measuring the module's actual live rendered width at the bar's
old 15px font (177px) and adding headroom to stop it jittering as digit counts
change (12KB vs 1.2MB vs 999B). Rather than re-measuring from scratch, scaled it
by the same ratio the font-size change in the previous pass introduced: JetBrains
Mono is monospace, so glyph advance width scales ~linearly with font-size --
200 * (12/15) = 160. Reloaded live (waybar's own file-watcher, same PID
afterward, no crash) rather than assumed.

## 2026-08-30 (narrower workspace buttons, one font size across the whole desktop)

- **`#workspaces button` padding**: `0 8px` -> `0 5px`. Same three states (idle
  gray / hover Lavender / focused Red underline) and layout-jump guard
  (transparent `border-bottom` reserving space so nothing shifts on hover),
  just narrower chips -- the ask was width, not anything else about them.
- **One font size (12) across every config that sets one explicitly**, instead
  of each app carrying whatever its own default happened to be:
  - `kitty` 15 -> 12 (this one was already sitting as live, uncommitted drift
    from before this session touched anything -- formalized it into the repo
    rather than fighting it, since it's exactly the value being standardized
    on anyway)
  - `waybar` (global bar text) 15px -> 12px
  - `zed` `ui_font_size`/`buffer_font_size`/terminal `font_size` 15.0 -> 12.0
  - `wofi` 16px -> 12px
  - `nwg-bar` (power menu) 15px -> 12px
  - `mako` (notifications) 10 -> 12
  - `sway` (`font pango:`, window title text) 10 -> 12

  **Deliberately left untouched**: `sway/.config/sway/lockconfig`'s
  `font-size=80`. That's swaylock's big on-screen clock/PIN-attempt display,
  not body text -- a fundamentally different UI role (glanceable from a few
  feet away, not read up close), and normalizing it to 12 would make the lock
  screen's whole reason for a large font pointless. No GTK-wide font-name
  override exists in this repo for either `gtk-3.0`/`gtk-4.0` `settings.ini`,
  so nothing there needed changing.

  12 isn't an unreasonable size on its own -- it's a common, legible terminal/
  UI size and matches what was already live in kitty -- but it is on the
  smaller side for extended reading specifically in `zed`'s buffer font and
  the waybar text glanced at across a room; worth a quick look after this
  lands and bumping just those two back up first if it feels cramped, rather
  than assuming the whole set needs to move together again.

Reloaded live to verify nothing crashed: `swaymsg reload` (font pango line),
waybar (auto-reloads config/style.css via its own file-watcher, still running
same PID afterward), `makoctl reload`. No visual regression tooling available
in this session to pixel-verify beyond that, but every change here is a plain
numeric font-size/padding value, not a codepoint or anything else with a
history of silent corruption in this repo.

## 2026-08-29 (docker cruft reclaimed; .pacnew/.pacsave files analyzed)

Followed up on the two items flagged earlier.

**Docker**, done directly (no sudo needed, `yash` is already in the `docker` group):
inspected exactly which volumes each stopped container actually references before
touching anything -- `postgres` -> named volume `postgres-data`, `pgadmin` -> one
anonymous volume, both still "in use" from Docker's own point of view even while
their containers are stopped, so neither `docker volume prune` nor manual removal
would ever touch them. The other 5 volumes had zero container references at all
(running or stopped) -- confirmed, then removed. Same check for images: `alpine`
and `nginx` had zero containers referencing them (not even a stopped one), while
`postgres:18`/`postgres:latest` (same image ID) and `dpage/pgadmin4:latest` are
still the exact images the stopped containers point to. Removed `alpine`/`nginx`
(~254MB) and the 5 orphaned volumes (~66MB). Containers, their real volumes, and
the images they actually reference are all untouched -- `docker start postgres`/
`docker start pgadmin` still works exactly as before.

**`.pacnew`/`.pacsave` files**, diffed and analyzed (system has no `pacdiff` --
`pacman-contrib` isn't installed -- so diffed each manually against its live
counterpart):
- `/etc/pacman.d/mirrorlist.pacnew` -- **do not apply**. The live file has real,
  working, hand-picked India-region mirrors; the `.pacnew` is upstream's blank
  template with every server commented out. Applying it would leave pacman with
  zero usable mirrors. Recommendation: just delete the `.pacnew`.
- `/etc/bluetooth/main.conf.pacnew` -- safe to apply. Only real live customization
  is an explicit `AutoEnable=true`; the `.pacnew` comments that same line out, but
  its own documented default is also `true`, so behavior is unchanged either way.
  Everything else added is a new, fully-commented `[ChannelSounding]` section --
  inert until someone opts in. Recommendation: adopt the `.pacnew`.
- `/etc/locale.gen.pacnew` -- **do not apply**. It comments out `en_US.UTF-8`,
  which the live file has active and generated. Applying it wouldn't break
  anything immediately, but a future `locale-gen` run would stop regenerating
  that locale. Recommendation: delete the `.pacnew`, keep the live file as-is.
- `/etc/greetd/config.toml.pacsave` -- fully orphaned. `greetd` isn't even
  installed anymore (`pacman -Q greetd` -- not found) and `sddm` is the actual
  enabled display manager; the live `config.toml` this `.pacsave` was saved
  alongside doesn't exist either. Recommendation: `sudo rm -rf /etc/greetd`.

Handed off as exact commands (see below) rather than applied -- all four live
under `/etc`, root-owned, outside this session's access.

## 2026-08-29 (verified: the handed-off sudo cleanup ran clean)

User ran the two hand-off commands from the pass above (`pacman -Rns` on the 12
orphans, `pacman -Sc`). Verified the result rather than assuming it went fine:
`/var/log/pacman.log`'s transaction shows exactly the 12 flagged packages removed
plus 4 of their own now-orphaned sub-dependencies (`wayland-protocols`,
`python-tqdm`, `ninja`, `libmfx`), zero errors/warnings, clean completion. Disk
38G -> 24G used. `pacman -Qdtq` (orphans), `pacman -Qk` (missing package files),
and `pacman -T $(pacman -Qqe)` (unsatisfied deps) all come back clean. Confirmed
the non-debug counterpart of every removed `-debug` package is still installed
and actually running (`swayfx`, `swaylock-effects`, `sway-audio-idle-inhibit-git`,
etc. -- `-debug` packages only ever contained split-out debug symbols, never the
real binary). `systemctl --failed` clean at both system and `--user` scope. Repo/
stow state unchanged. Docker was untouched, as recommended -- still needs a
manual look before anything there gets pruned.

## 2026-08-29 (broader cleanup: empty repo dir, npm cache, system cruft surveyed)

Asked to look at the whole setup for stability/reliability again and remove anything
unnecessary. Repo/stow/systemd health re-checked clean (no regression since the
stability pass above). Widened the sweep to actual disk/package cruft this time,
not just config correctness:

**Fixed directly (safe, no data loss possible):**
- `zed/.config/zed/themes/` was an empty directory sitting in the repo tree,
  genuinely untracked by git (git can't represent empty dirs, so `git status` never
  showed it) -- a fresh clone + stow would never recreate it, meaning it did
  nothing for anyone; almost certainly leftover from Zed's own first-run config
  scaffold getting vendored wholesale when the `zed` package was created. Removed.
- `~/.npm` cache was 312M, entirely regenerable. Cleared with `npm cache clean
  --force`, down to 124K.

**Surveyed, not touched -- needs `sudo` (outside this session's access) or a
judgment call about real data this session can't make safely:**
- **12 orphaned pacman packages** (`pacman -Qdtq`): `bruno-bin-debug`, `ffmpeg4.4`,
  `go`, `meson`, `mongosh-bin-debug`, `scdoc`, `sway-audio-idle-inhibit-git-debug`,
  `swayfx-debug`, `swaylock-effects-debug`, `wlogout-debug`, `wlroots0.20`,
  `yay-debug` -- installed as dependencies, nothing currently requires them.
  `sudo pacman -Rns $(pacman -Qdtq)` removes them; worth a quick skim of the list
  first since "orphaned" means "nothing depends on it right now," not "definitely
  never wanted."
- **`/var/cache/pacman/pkg/` is 8.6G**, including a couple dozen `download-*`
  temp directories this session couldn't even read (root-owned) -- normal pacman
  cache accumulates every version ever installed, not just the current one.
  `sudo pacman -Sc` clears everything except currently-installed versions; `yay
  -Sc` for the AUR cache too. Installing `pacman-contrib` gets you `paccache -d`
  (dry-run preview) if a look-before-you-leap pass is preferred over pacman's
  built-in prompt.
- **Docker has real reclaimable space, but some of it may be wanted data**:
  `docker system df` shows 2 stopped containers (`postgres`, exited 2 weeks ago;
  `pgadmin`, exited 2 months ago -- both clean exits, not crashes) and 2 fully
  dangling images (`alpine`, `nginx` -- zero containers using either). `docker
  image prune` is safe (only removes untagged/dangling images, and none of the
  5 images here are actually dangling in that sense -- so it'd be a no-op; the
  reclaimable size docker reports is against currently-unused-but-tagged images,
  which needs `-a` and is exactly the kind of thing worth a manual look first).
  Deliberately did **not** run `docker container prune` or `docker volume prune`:
  5 of 7 docker volumes are unattached, and at least one is very likely the
  `postgres` container's actual database files -- pruning containers/volumes
  blindly could permanently delete a real local database with no backup. Left
  for the user to review with `docker volume ls` / `docker inspect postgres`
  before deciding.

Journal (322.7M total, 103.5M user-level) and the wallpaper archive (60/60 files,
self-capped at `MAX_ARCHIVE_FILES`, 20M total) were both already within normal,
self-managed bounds -- nothing to do there.

## 2026-08-29 (stability pass: missing symlink, dead archive symlinks, a false alarm chased down)

Asked to check for "corrupt files" and confirm the whole system is stable. Checked
systematically rather than guessing: `git status`, a repo-wide broken-symlink scan
(`find ~ -xtype l`), every `systemctl --user` unit's actual state + journal, and
system-level failed units / disk / memory. Two real, fixed issues, and one thing
that looked broken but wasn't:

- **`tmux.service`'s stow symlink was simply never created.** `~/.config/systemd/
  user/tmux.service` didn't exist at all, even though `systemd/.config/systemd/user/
  tmux.service` is a real, correct file in this repo (and got edited earlier today
  for the plugin-path fix above) -- `stow -n -v -t ~ systemd` confirmed it as a
  pending `LINK`, not a conflict, so it had just never been linked, probably because
  `stow systemd` was last run before this particular unit file existed in the
  package. Harmless while the unit stays intentionally un-enabled (per `install.sh`),
  but `systemctl --user enable --now tmux.service` would have failed outright with
  "unit not found" if anyone tried it. Fixed with `stow -R -t ~ systemd`; confirmed
  `tmux.service` now shows `Loaded: loaded ... linked` (still correctly not
  `enabled` -- the restow only fixes the missing symlink, doesn't opt it in).
- **Five dead, broken symlinks inside `~/Pictures/Wallpapers/Archive/`** (dated Jun 7,
  Jun 14, Jun 15, Aug 12, Aug 23 -- clearly debris from earlier iterations of
  `fetch_wallpaper.sh`'s archiving logic, predating the current `-type f` guard in
  the archive `find`/`mv` step, which correctly excludes symlinks going forward).
  Each pointed at a plain-date-named file (`Active/wallpaper-20260607.jpg` etc.)
  that no longer exists there, since `Active/` only ever holds the current day's
  file. Confirmed genuinely dead via `readlink -f` before deleting, and confirmed
  no *other* corruption in the wallpaper pipeline while at it: scanned every real
  archived `.jpg` with `file --mime-type` for the historical "JSON blob saved as
  .jpg" bug (documented above) -- none found, `is_valid_image()` is doing its job.
  Deleted the 5 dead links; 55 genuine archived wallpapers untouched.
- **False alarm, chased down rather than assumed**: `swayidle.service` showed as
  crash-looped in the journal (`status=253`, "Unable to connect to the compositor")
  right after this boot, then landed `inactive (dead)`. Looked like a real bug at
  first glance. Traced it fully: the crash-loop itself is the already-documented,
  harmless startup race (`swayidle.service` is `WantedBy=default.target` so systemd
  auto-starts it before sway's own `dbus-update-activation-environment --all` has
  run) -- and the reason it's *staying* stopped afterward isn't a bug at all:
  `~/.local/state/caffeine/enabled` exists (caffeine mode has been ON since
  2026-08-28 16:37), so `swayidle-startup.sh` is correctly stopping it every login,
  exactly as designed. Confirmed via `WAYLAND_DISPLAY` being present in
  `systemctl --user show-environment` and a clean manual `swayidle -C ...` run
  succeeding outside the race window. **Not fixed, because it isn't broken** --
  flagged to the user instead: caffeine mode has quietly been on for over a day,
  meaning idle lock/dim/suspend have been off that whole time, which may or may not
  be intentional.

System-level check: no failed system units, 406G free disk, no swap pressure,
9.6G RAM with 7.8G free. Nothing else needed attention.

## 2026-08-29 (full repo audit, continued: docs staleness, a second dead ordering directive)

Read through every remaining config in the repo (mako, wofi, nwg-bar,
networkmanager-dmenu, zed, gtk, xdg, docker security docs, all systemd units, every
script under `scripts/.local/bin/` and `sway/.config/sway/scripts/`) looking for the
same two things as the tmux fix above: redundant/uncoordinated config, and stale docs.
Most of it checked out clean -- well-commented, internally consistent, no dead code.
Two real findings:

- **README.md's repository-structure tree and manual `stow` command example were
  missing `networkmanager-dmenu`** -- a fully-wired package (confirmed correct in
  `docs/ARCHITECTURE.md`'s package-map table and `packages/pacman.txt` already), just
  never added to these two illustrative lists when the package was introduced. The
  "stow everything" catch-all command in the same section already picks up new
  packages automatically (`find . -maxdepth 1 -mindepth 1 -type d ! -name packages
  ! -name docs ...`), so this was cosmetic/doc-only, not a functional gap -- but a
  reader following the manual per-package example would've missed it. Added it to
  both lists.
- **`wallpaper.service`'s `After=network-online.target` is itself a no-op** for the
  same underlying reason `graphical-session.target` was found to be one in the
  previous audit pass: `systemctl --user list-unit-files network-online.target`
  returns zero unit files -- it's a system-level target never instantiated in the
  `--user` manager's namespace, so ordering against it is accepted but enforces
  nothing. Not a functional bug in practice -- `fetch_wallpaper.sh`'s own `nmcli`
  connectivity check, download timeouts, and three-tier fallback already fully cover
  "network isn't up yet" -- but the unit file's own ordering directive was
  misleading about where that protection actually comes from. Documented in
  `docs/ARCHITECTURE.md` rather than deleted, since it costs nothing and still states
  the intent even though it doesn't enforce it.

## 2026-08-29 (desktop audit: dead lock script removed, wallpaper boot race fixed)

Asked to audit the wallpaper/lock screen setup specifically for redundancy and
boot reliability. Two real, concrete findings, not just a general tidy-up:

**Dead code**: `sway/.config/sway/scripts/lock.sh` was a second, completely
different swaylock invocation (small plain ring, no theming, no clock) sitting
next to the real one (`lockconfig`, Catppuccin-themed, used by all four actual
lock trigger points: the manual keybind, the idle timeout, before-sleep, and the
power menu's Lock button). Confirmed it was referenced nowhere with an exact grep
for the literal filename -- an earlier sloppier attempt with an unescaped `.` in
the pattern had falsely matched prose like "padlock shape" in this very
CHANGELOG, which is exactly the kind of false-confidence a lazy grep produces.
Deleted, re-stowed to clean up the dangling symlink it left in `~/.config/sway/
scripts/`.

**Wallpaper boot race**: `wallpaper.timer`'s `Persistent=true` catches up a
missed daily run on boot, but `wallpaper.service` is only ordered `After=
network-online.target` -- nothing ties it to sway actually being up yet.
`graphical-session.target` looked like the fix, checked before assuming it'd
help (`systemctl --user status graphical-session.target`): real loaded unit,
stays `inactive (dead)` the entire session, since nothing in this sway config
ever activates it -- would've been a no-op dependency. A boot-time catch-up run
could genuinely race sway's own startup and hit `apply_background()`'s single
instant socket check before the IPC socket exists -- `current.jpg` still gets
updated on disk either way, but the live `swaymsg` apply would silently give up,
leaving yesterday's wallpaper showing until a reload that never happens on its
own. Fixed with a 20s retry loop instead of one check -- costs nothing in the
normal case (manual click, or the timer's ordinary daily run well after login),
where the socket's already there and it returns on the first try.

Also traced whether a genuinely from-scratch install would work at all:
`install.sh` enables the wallpaper timer before sway has ever started, but
`Persistent=true`'s standard systemd semantics fire an immediate catch-up run in
that case, which reaches `current.jpg`'s symlink creation regardless of whether
the live apply succeeds -- so sway's static `output * bg current.jpg fill` line
should find a real file on its very first startup, not a dangling reference. Not
independently verified with an actual fresh install (same documented gap the
rest of `install.sh` already has) -- rests on documented systemd behavior, not a
fresh empirical test.

## 2026-08-29 (wallpaper button was always fetching the exact same image)

Reported clicking the wallpaper icon repeatedly always produced the same
wallpaper. Verified the actual cause rather than assuming the script was
broken: curled the fixed API URL (`index=0`, `mkt=en-US`) twice a few seconds
apart and compared md5sums -- identical. Bing's "wallpaper of the day" for a
given index+market is genuinely static for the whole day; `WALLPAPER_URL`
being one hardcoded URL meant every click just re-downloaded the same bytes
no matter how many times it ran.

Also verified what actually *does* vary it before building a fix around
assumptions: `index` (0-7ish, recent past days) changes the photo, and so
does `mkt` (country/locale) -- tested six real markets for the same real day
and got three distinct images (en-US/de-DE/fr-FR shared one, en-GB had a
different one, ja-JP/zh-CN shared a third). Matches what was actually asked
for -- "wallpaper of the day... from other countries."

Replaced the fixed URL with `wallpaper_url()`, called with a random recent
index (0-3, stays fresh rather than reaching deep into Bing's archive) and a
random market from a list of ~20 real ones. Re-rolled on every retry
attempt too, not just once per run, so a validation failure doesn't waste
three attempts hammering the same bad combination.

Verified live with three real consecutive runs (not just reasoning about the
code): got index=3/mkt=ja-JP, index=2/mkt=ja-JP, and index=2/mkt=it-IT --
three different combinations producing three different md5sums between
them, versus the old behavior's one fixed hash that would've stayed
identical all day regardless of how many times it was clicked. Filenames
now include the chosen index+market too, so multiple fetches in one day
land as distinct archived files instead of colliding on a date-only name.

## 2026-08-28 (wallpaper icon padding: fa-image sits off-center in its own cell)

Reported the icon had visibly more space on its left than its right. Measured
rather than guessed, same discipline as the caffeine icon's own asymmetric
padding fix earlier in this repo: at the shared symmetric 12px/12px padding
every module gets by default, the glyph's actual ink sat with a 12px gap on
its left but only 7px on its right (pixel-sampled the pill's background
boundary against the glyph's own ink boundary) -- `fa-image`'s glyph has
more built-in left-side bearing than right in this font, same class of issue
as the caffeine coffee-cup icon, just the opposite direction.

Shifted to `padding-left: 9px` / `padding-right: 15px` (a 3px correction each
way off the 12/12 midpoint, close to the ~2.5px an even split of the
measured 5px imbalance would call for). Verified the shift moved in the
right direction: re-measured after, the ink moved left by exactly 3px,
matching the padding-left reduction precisely -- confirms the mechanism is
working as intended. Couldn't get a fully clean final left-gap-vs-right-gap
verification, though -- this module sits close enough to the docker pill
right next to it (2px margin, deliberately tight) that a background-color
scan picks up both pills as one contiguous region with no way to
automatically tell where one ends and the other begins. Flagged as a real
measurement limitation rather than claiming a precision this method
couldn't actually deliver -- the direction and rough magnitude are verified,
not a pixel-perfect final balance.

## 2026-08-28 (wallpaper icon swap: fa-image instead of md-wallpaper)

`md-wallpaper` didn't look good -- swapped for `fa-image`/`fa-picture-o`
(`f03e`), the classic mountain-and-sun-in-a-frame glyph. Simpler than the
MDI wallpaper icon, and matches the FontAwesome convention most of this
bar's other icons already use (wifi, bluetooth, lock, battery) rather than
introducing yet another icon family for one button. Verified present in the
font first, same discipline as every other icon in this repo.

Verified live: pixel-sampled the pill boundary again at the same position
(x1430-1444) -- still a clean dark pill bounded by real wallpaper colors on
both sides, Rosewater renders correctly, higher pixel count than the old
icon (59 vs 24), consistent with a simpler, bolder glyph.

## 2026-08-28 (wallpaper refresh icon in waybar, left of docker)

New `custom/wallpaper` module, placed right before `custom/docker` in
`modules-right` as asked. Reuses the existing `fetch_wallpaper.sh` pipeline
directly rather than writing a new one -- it already had everything needed
(download, retry, real image validation, safe fallback, `flock` so a manual
click can't race the daily timer), just needed a trigger and some feedback.

Added `notify-send` calls at the points that matter -- start ("Fetching a
new one..."), success (using the new wallpaper itself as the notification
icon via `-i`), fallback used, and total failure -- since the script used to
be silent, log-file only. Fine for an unattended daily timer, not fine for a
manual click that gives zero feedback for the several seconds a real
download takes. Benefits the daily timer too, not just this new button.

Icon is `md-wallpaper` (`f0e09`), a genuine dedicated "wallpaper" glyph,
colored Rosewater -- the one hue in this palette that was still completely
unused anywhere in the bar, fitting for a personalization action rather than
reusing a status color that already means something else. No `exec`/
`interval` on the module at all -- confirmed via `man waybar-custom` that
`exec` isn't mandatory, a static `format` + `on-click` is a valid custom
module on its own, since there's no changing state to poll for a plain
action button.

Caught the same recurring codepoint-corruption issue immediately (`"format":
""` landed empty from a raw pasted glyph) and forgot the module wasn't in
any of the shared pill-styling CSS selector lists at first, which left it
rendering as bare unstyled text -- added `#custom-wallpaper` to the
background/border list, the padding-override list, and the hover-accent
list, matching every other module.

Verified thoroughly: pixel-sampled the pill's actual background boundary
(clean dark tone x1430-1444, real wallpaper colors immediately outside on
both sides -- not just eyeballing a noisy full-height ASCII render, which
initially looked ambiguous), and ran the on-click script exactly as waybar
would invoke it (`sh -c`) -- real download succeeded, wallpaper genuinely
changed live on the machine, log confirms the full pipeline ran clean.

## 2026-08-28 (active workspace matches the focused window border: both Red)

Asked to make the workspace indicator match the focused window border's
color, changing the workspace side. `#workspaces button.focused` switched
from Sapphire to Red, matching `client.focused` in `sway/config` -- both
"this is the active one" signals now use the same hue instead of two
different "active" colors in different parts of the setup. Mauve stays
untouched as the bar's one hover/interactive accent elsewhere.

Verified live: switched to workspace 1, pixel-searched the workspace
region -- Red present at exactly the number-glyph and underline positions
(y13-33), Sapphire completely gone from that area.

## 2026-08-28 (backlight icons: real empty-to-full pie fill, not MDI's sun-ray set)

User reported the dimmest icon (1% brightness) looked like a full circle --
checked this for real rather than assuming the percentage-tiering math was
wrong (it wasn't): set brightness to a genuine 1% via `brightnessctl`,
screenshotted, and rendered the actual icon as an ASCII brightness map. It
really was a solid, densely-filled disk with zero rays or partial elements --
confirmed the root cause is the icon choice itself, not a tiering bug.
`md-brightness_1` (the MDI "sun ray count" icon this repo picked earlier) is
apparently just a plain solid dot in MDI's own design language (the "base," no
rays yet) -- reads as "complete/full" to anyone who doesn't already know that
convention, the opposite of what a status icon should communicate.

Switched to `md-circle_slice_1` through `_8` (picked 1/3/5/7/8 for a 5-tier
spread) -- a genuine pie-chart fill progression, same visual language as
battery/volume/wifi's own "empty container gradually fills up" icons already
used elsewhere in this bar, instead of a ray-count metaphor that doesn't read
the same way.

Verified live, not just by eye: rendered the actual icon as a detailed ASCII
brightness map at real 1% (mostly hollow ring, one small filled wedge visible,
pixel count dropped from 104 to 10 compared to the old icon at the same
brightness) and real 90% (densely filled disk, just a thin unfilled outline
remaining) -- a genuine, intuitive empty-to-full contrast between the two,
confirmed from the actual rendered pixels rather than assumed from the icon
names.

## 2026-08-28 (focused window border: Red, the actually-dominant pick)

Clock time/date (Blue/Maroon) landed well; the border's Mauve didn't --
asked for something more "dominant." Red is the single boldest, most
commanding hue in this palette. Named the real trade-off before shipping it
rather than after: Red is reserved everywhere else in this setup for actual
alerts (network disconnected, battery critical, the power button), and this
is the fourth different border color tried in a row (Mauve -> Sapphire ->
Lavender -> Mauve -> Red) -- worth being explicit that a persistent "this
window is focused" fixture reads differently from a transient alert pill,
rather than silently hoping that distinction holds.

Verified live against the same real window as every prior border-color
entry: Red renders at 1245 pixels along the top border (consistent with the
1244 every previous color measured at), Mauve completely gone from that
position.

## 2026-08-28 (royal color trio: window border, clock time, clock date)

Asked for "royal colors" specifically across the window border, clock time,
and clock date, and to stop iterating on Lavender for the border. Went with
an actual regal color story instead of three unrelated picks:

- **Window border** -> Mauve. This repo's own earlier comments already
  nicknamed it "Royal Mauve" -- it's the literal royal purple of this
  palette. Overrode the earlier concern about it double-booking waybar's
  universal hover accent -- that reasoning was about avoiding meaning
  overload, not about beauty, and beauty is what was asked for this time.
  The two contexts (a persistent window border vs a brief waybar hover
  flash) don't actually read as confusable in practice.
- **Clock time** -> Blue, not Sapphire. Sapphire was already tried once on
  the *date* in an earlier pass and rejected specifically for reading too
  close to Sky (network.wifi) despite not sitting adjacent to it -- reusing
  it here would've repeated a mistake this repo already learned from. Blue
  is a properly saturated, distinct "royal blue" without that problem.
- **Clock date** -> Maroon. Burgundy/wine, historically a royal-robe color,
  already used elsewhere in this bar (pulseaudio, bluetooth.on) without
  issue since neither sits near the center clock.

Verified live: pulled the real focused window's rect again (same window,
same x17/y58 as the last two border-color entries), confirmed Mauve renders
at exactly the same 1244 pixel positions Lavender and Sapphire occupied
before it. Confirmed Blue and Maroon both land at the clock's established
x-positions (time ~x830+, date ~x928+, matching every prior clock-color
verification in this file).

## 2026-08-28 (focused window border: Lavender, take two on "beautiful")

Asked to just pick something beautiful for the focused window border, rather
than continuing to iterate on Sapphire. Considered Mauve first -- it's
Catppuccin's own flagship accent and the most common community choice for
exactly this -- but it already has a specific job as waybar's one universal
hover/interactive signal, and doubling it here would blur that meaning even
though window borders and waybar hovers are physically separate contexts.
Landed on Lavender: barely used anywhere else (just the clock's time text and
one workspace hover state), genuinely one of the more elegant hues in this
palette, and free to mean one clean thing here -- this is the active window.
Sapphire stays workspace-only in waybar, untouched.

Verified live against the same real open window as the previous entry (same
rect, x17/y58/1886x1005): Lavender now renders at the exact same 1244 pixel
positions Sapphire occupied at the top border, and Sapphire itself is
completely gone from that location (0 matching pixels) -- confirms a clean
swap, not a partial/leftover state.

## 2026-08-28 (focused window border: Sapphire, tighter gaps)

Real sway window borders this time (`client.focused` in `sway/config`), not
waybar -- distinct from the workspace indicator's own earlier Mauve ->
Sapphire change. Same reasoning applied here too: Mauve stays waybar's one
universal hover/interactive accent, so the focused window (same "this is
where you are right now" meaning as the focused workspace) gets its own
color instead of sharing Mauve for both. `client.focused`'s border,
indicator, and child_border all switched to Sapphire (`#74C7EC`);
background/text left alone.

"Margin" read as gaps -- the config's own existing comments already use
"Margins / Gaps" interchangeably (`### Window Geometry (Margins / Gaps)`,
and a later comment about outer gaps: "there's always a visible margin to
the screen edge"), so that's the established vocabulary in this repo, not
a guess. Reduced both `gaps inner` (8 -> 4) and `gaps outer` (9 -> 4).

Verified live against a real open window, not just a clean reload: pulled
its actual rect via `swaymsg -t get_tree` (x17,y58, 1886x1005), screenshotted,
and pixel-searched right at those exact boundary coordinates -- found Sapphire
solidly along both the top edge (1244 matching pixels at y58) and the left
edge (400 matching pixels at x17), confirming the real border color, not just
that the config parsed.

## 2026-08-28 (battery: real charging icon with the lightning bolt built in)

Follow-up: wanted the charging icon to actually show a bolt again, from "the
same family" as the plain battery icon, not just rely on color. Previous entry
concluded this wasn't possible because `format-icons` looked like a single flat
array shared by every format variant -- wrong, caught by reading waybar's
actual source (`ALabel::getIcon`, `src/ALabel.cpp`) rather than trusting the
man page summary alone this time: `format-icons` can be an **object**, and the
battery module builds a lookup-key list `{status+"-"+state, status, state}`
(confirmed `status` gets lowercased with spaces turned into dashes before this,
matching the `#battery.charging` CSS class already in use) -- falling back to
a `"default"` key. Critically, each value in that object can *itself* be an
array, independently capacity-tiered exactly like the flat form. So
`{"charging": [...5 icons...], "default": [...5 icons...]}` genuinely works:
whichever status is active picks its own tiered set.

Used a real "battery with a bolt inside" icon family (`md-battery_charging_10`
through `_100`, verified present in the font) for the `"charging"` key, and
switched `"default"` to the matching plain `md-battery_*` set instead of the
old FontAwesome one, so charging/non-charging read as the same visual family
with just the bolt as the distinguishing detail, not two unrelated icon styles
stitched together.

Hit the raw-glyph corruption bug again, but in a new form -- `\U000fXXXX`
8-digit escapes (needed for these supplementary-plane codepoints, all above
`U+FFFF`) got silently truncated in transport this time: `\U000f089c` landed
as `\uf089` (4 digits) plus a stray literal `c` character, valid JSON but
wrong content, caught only by checking codepoints after writing -- the same
discipline that already caught the plain raw-character version of this bug
several times earlier in this session. Confirmed via an isolated `python3 -c`
call that the escape syntax itself is correct in isolation; something in this
specific heredoc's transport mangled it. Fixed by sidestepping escape-literal
parsing entirely -- built the strings with `chr(0xf089c)` etc. instead, which
can't be misinterpreted the way a backslash sequence can.

Verified live: valid JSON, clean waybar reload with no errors (confirms the
object-keyed `format-icons` syntax parsed correctly), and the battery pill
still renders Green at the real current capacity (90%, discharging) with a
comparable icon pixel count to prior checks -- consistent with a real glyph
rendering, not a blank/missing one. Could not force an actual charging session
to visually confirm the bolt icon itself renders -- same real limitation as
the previous entry, still resting on the mechanism being correctly wired
rather than a live A/B screenshot of it charging.

## 2026-08-28 (battery: real percentage gradient, icon now tiers while charging too)

Checked the actual live state first rather than guessing: real capacity 93-94%,
genuinely `Discharging`. Confirmed via pixel search it *was* already rendering
correctly (Green, the healthy-discharging color from an earlier pass) -- so the
color mechanism itself wasn't broken, but two real gaps explain what looked like
"not changing": color only had two emergency breakpoints (warning at 30%,
critical at 15%) with everything from 31% to 100% rendering the exact same flat
Green, and the icon was completely static (`format-charging`/`format-plugged`
had a hardcoded bolt glyph, no `{icon}`) whenever actually plugged in --
capacity-tiering only ever worked while discharging.

**Color**: `states` turns out to accept arbitrary names, not just
warning/critical (`man waybar-states`: "Every entry consists of a `name` and
a `value`"). Added a third tier, `"moderate": 60` -> Yellow, between the
existing warning (Peach) and critical (Red), positioned in the stylesheet
between `.full` and `.warning` so a genuinely low battery still overrides it via
the same source-order logic already used for the other states. Now: >60% Green,
31-60% Yellow, 16-30% Peach, <=15% Red -- an actual gradient instead of two
thresholds plus one flat color for the other 70 points of range.

**Icon while charging**: `format-icons` turns out to be a single array shared
by every format variant (confirmed: no per-status icon set exists in the
battery module's schema) -- so a dedicated MDI `battery_charging_10..100` tiered
set (found and verified present in the font, but not usable here since waybar
can't switch icon arrays by status) wasn't the fix. Real fix:
`format-charging`/`format-plugged` now use `{icon}` too, pulling from the same
tiered array `format` already used -- same "icon shape = one concept (capacity),
color = another (status)" split already used elsewhere in this bar (e.g. the
volume mute icon). Trade-off: lost the static bolt glyph's obvious "this is
charging" shape, but color already carries that signal clearly (Yellow while
charging, Teal when full) -- flagged in case that trade isn't wanted back.

Verified live: reloaded clean, pixel-confirmed battery still renders Green at
the real 93% capacity (correctly *not* falsely triggering the new 60% Yellow
tier). Couldn't verify the moderate/warning/critical Yellow/Peach/Red bands or
the charging icon's tiering with real live A/B tests -- would need the actual
battery to drain into those ranges or to actually be plugged in, neither of
which could be forced from here -- this rests on the states mechanism already
being independently proven correct in an earlier pass, not a fresh live test
of every band.

## 2026-08-28 (whole bar reorganized: status indicators left, controls right)

Full layout reorder, requested as a coherent principle rather than a one-off
tweak: status/indicator modules (workspace, bluetooth, wifi, network speed)
read left to right on the left side, clock stays centered, and everything you
actually click or toggle (lock states, docker, caffeine, brightness, volume,
battery, power) lives on the right, in that order. Caps/num lock explicitly
placed right before docker per the request.

```
Left:   [workspaces] · [bluetooth][network][network#speed]
Center: [time][date]
Right:  [caps/num lock][docker][caffeine] · [backlight][pulseaudio] · [battery] · [power]
```

Just reordering `modules-left`/`modules-right` wasn't enough on its own --
several margin/grouping CSS rules were written assuming the *old* adjacencies
(docker used to mark "start of the left status group", bluetooth used to mark
its end). Re-derived the grouping margins for the new clusters: bluetooth now
starts the left connectivity cluster (was docker's old role), caffeine now
ends the new device-controls cluster on the right (docker+caffeine+lock
states tight together, gap before brightness/volume) instead of bluetooth
ending a group that no longer exists in that position.

Verified live rather than trusting the reorder on paper: screenshotted the
reloaded bar and pixel-searched for six different modules' known colors
across the full bar width. Every ordering signpost landed where it should --
workspace (Sapphire) at the far left (x12), wifi (Sky) starting only after a
gap consistent with bluetooth preceding it (x242+), time/date centered
(x830-1078), docker (Blue) now clearly in the right portion (x1480-1492), and
the power button (Red) as the absolute rightmost element, right at the
screen edge (x1894-1904).

## 2026-08-28 (capslock/numlock: hidden entirely when off, not just dimmed)

Wanted them to disappear completely (zero bar space) when off, each
independently -- only one showing if only one is locked. Found the exact
mechanism in `man waybar-custom`: `hide-empty-text` ("Disables the module
when output is empty") removes the whole module from the layout, not just
blanks its text. Added it to both `custom/capslock`/`custom/numlock`, and
`keylock-status.sh` now outputs `"text":""` for the normal unlocked state
(previously a dim gray icon+badge). A genuine error case (no LED device
found at all) still shows something rather than silently vanishing --
that's a real problem, not an "off" state.

This broke the "one merged pill" look from two entries ago -- that treatment
(capslock rounded-left-only, numlock rounded-right-only, touching with no
seam) assumed both are always present. With either now able to disappear on
its own, a half-rounded pill with its open edge flat would look visibly cut
off whenever only one shows -- the common case now, not an edge case.
Reverted to two independent full pills rather than attempting fragile
sibling-aware CSS to conditionally re-merge them only when both happen to be
visible, which wasn't practical to verify reliably. Correctness over keeping
a cosmetic that no longer fits the new behavior.

Hit the same raw-glyph-paste corruption bug again while editing
`keylock-status.sh` -- `ICON=$''` landed as a genuinely empty string,
caught by checking `hex(ord(ch))` codepoints immediately after writing
rather than assuming the paste worked (established discipline in this repo,
paid off again). Fixed using bash's own `$'\uXXXX'` ANSI-C-quote escape
syntax instead -- plain ASCII text in the file, bash itself decodes it to
the real character at runtime, so there's nothing for the paste to corrupt.
Verified directly: `bash -c "echo -n \$'\uf023'"` piped through Python
confirmed the exact right UTF-8 bytes.

Verified live: pixel-sampled the row from workspaces through where
capslock/numlock used to sit -- one continuous dark pill-background tone
the whole way, transitioning directly into docker's own small intended gap,
instead of the ~150px both indicators used to occupy together.

## 2026-08-28 (network speed fixed width; capslock recolored off pale Yellow)

Two separate asks. First: battery was checked and turned out fine -- at the
time (38%, genuinely `Discharging` per `/sys/class/power_supply/BAT1/status`,
not charging), neither the warning (30%) nor charging color applied because
neither condition was true; it should render Green (the healthy-discharging
state added earlier), not nothing.

**Network speed**: `{bandwidthDownBytes}`/`{bandwidthUpBytes}` change digit
count constantly (12KB vs 1.2MB vs 999B), which was making the whole pill
visibly grow and shrink every couple seconds. Measured the actual live
rendered width first (177px) rather than guessing, then set `min-width:
200px` on `#network.speed`/`#network-speed` for real headroom. Verified live:
pixel-sampled the pill's background boundary after reload, found it now
spans ~204px, matching the new fixed width instead of the old content-only
177px.

**Capslock color**: was Yellow (`#F9E2AF`), read as washed-out/whitish --
Catppuccin Mocha's whole palette is pastel by design and Yellow specifically
is one of its palest members, and the glow's blur softened it further.
Switched to Peach (`#FAB387`) -- meaningfully more saturated (warm orange,
not pale cream) while keeping the same "warm heads-up, not alarming" feeling
Yellow was going for. Num Lock's Teal is unchanged (not pale in the same way,
no complaint raised about it).

## 2026-08-28 (capslock/numlock: merged into one pill instead of two)

Asked to put both in a single group rather than two separate pills sitting
side by side. Kept them as two independently clickable custom modules
underneath (merging into one module would lose per-key on-click, the thing
just added) but made them visually read as one: capslock is the left half
(rounded left corners only, no right border), numlock is the right half
(mirror image), touching with no seam. Needed the same negative-margin trick
already used for the clock/time pair -- config's top-level `"spacing": 5`
puts 5px between every pair of sibling modules regardless of their own
margins, so `margin-left: 0` alone would've still left a visible gap.

Verified properly this time rather than trusting a single noisy scan: the
wallpaper bleeding through gaps between pills made a broad region search
unreliable (same class of issue hit before), so sampled raw pixel values
along a row instead. From capslock's start to numlock's end, every sampled
pixel stayed in a tight dark range (17-30 per channel) with no jump to
wallpaper brightness anywhere -- confirmed continuous. Then sampled the same
way from numlock into docker as a positive control, specifically to prove
the method would actually catch a real gap: found exactly that, colors
jumping to (183,167,131)-range wallpaper tones in the real gap before
docker. Confirms the capslock/numlock merge is genuinely seamless, not just
an assumption that the CSS technique worked.

## 2026-08-28 (capslock/numlock: click to toggle, hover tooltip, real cursor)

Wanted mouse click-to-toggle, a hover tooltip saying which lock it is, and a
pointer cursor on hover. None of that is possible with waybar's built-in
`keyboard-state` module -- checked `man waybar-keyboard-state` first rather
than fighting CSS against it: no `on-click`, no `tooltip`, nowhere in its
config schema at all. Replaced it with `custom/capslock`/`custom/numlock`,
backed by two new scripts (same `{text,class,tooltip}` JSON pattern already
used for `custom/caffeine`/`custom/docker`), which support all three natively.

`keylock-status.sh` reads `/sys/class/leds/*::capslock|numlock/brightness`
directly -- the real kernel LED state, confirmed correct against actual live
state (numlock genuinely on, capslock genuinely off) at the time.

`keylock-toggle.sh` needed real investigation, not just wiring an `on-click`.
`wtype -k Caps_Lock` -- already used elsewhere in this repo -- does not
actually toggle the real lock state here (confirmed: the LED file stayed `0`
straight through it), because it injects through the `virtual-keyboard-
unstable-v1` Wayland protocol, which doesn't drive the same XKB lock-latch
machinery a real key event does on this compositor. Switched to `ydotool`
instead (official `extra` repo, added to `packages/pacman.txt`) -- injects
through `/dev/uinput`, indistinguishable from real hardware to the same
input pipeline, so it actually works. Checked the Arch package's file
listing before trusting it: ships its own systemd **user** service (no root
needed at runtime) and its own udev rule for `/dev/uinput` permissions --
clean, standard, not a loose workaround.

**Not yet installed** -- needs `sudo pacman -S ydotool`, a udev reload, and
`systemctl --user enable --now ydotool.service` (all three commands in
`docs/ARCHITECTURE.md`). Until then, clicking either indicator fails with a
clear `notify-send` telling you exactly which of those steps is missing,
rather than a silent no-op or a cryptic `ydotool` error -- verified this
fallback path directly.

Cursor needed no extra work at all: waybar shows a pointer automatically for
any module with `on-click`, standard GTK behavior, same as every other
already-clickable pill in this bar. Unrelated to the wofi popups' own cursor
limitation documented elsewhere -- different code path entirely.

## 2026-08-28 (capslock/numlock: fixed two real problems from the last pass)

1. **Couldn't tell which lock was which.** Sharing one padlock shape between
   caps/num (previous entry) meant color alone had to carry "which key is
   this" -- fine once memorized, not self-evident. Added a plain letter badge
   in the config's per-key `format` string alongside `{icon}`: `"A {icon}"`
   for capslock, `"# {icon}"` for numlock. Icon shape/color (padlock,
   Yellow/Teal) unchanged, just no longer the only signal.
2. **Activating a lock grew the whole bar's height.** Real regression from
   the previous pass's `font-size: 19px` bump on the locked state -- waybar's
   configured `"height": 41` didn't hard-clip the over-tall label, so the bar
   visibly grew the moment a lock activated and shrank back when it didn't.
   Removed the font-size change entirely; the `text-shadow` glow stays (it's
   paint-only, doesn't participate in layout/box-height calculation at all,
   confirmed via CSS fundamentals -- this is why it was never the actual
   cause), so the "damn noticeable" glow treatment survives without the size
   change that broke the bar.

Confirmed via `swaymsg` reload the bar reports back its configured height
(`Bar configured (width: 1920, height: 41)`) and `font-size` no longer
appears anywhere in the capslock/numlock CSS rules. Could not force a real
capslock/numlock toggle to visually confirm the height stays fixed while
actually locked (the same `wtype` limitation hit earlier -- synthetic
Caps_Lock presses don't flip the real LED/modifier state in this
environment) -- this rests on the CSS box-model reasoning (text-shadow
cannot affect height, font-size was the only property that could and is now
gone) rather than a live A/B screenshot.

## 2026-08-28 (capslock/numlock, take three -- real padlock, deliberately loud)

Neither prior attempt was noticeable enough. Switched to a real closed-padlock
icon (`fa-lock`, `f023`) for locked, open padlock (`fa-unlock`, `f09c`) for
unlocked -- back to waybar's shared `format-icons` pool (same icon set for
every key, per `man waybar-keyboard-state`) rather than a per-key hardcoded
glyph, since color (Yellow/Teal, unchanged) already tells capslock and numlock
apart and a genuine padlock shape reads faster than an arrow or a hashtag ever
would.

Made the locked state deliberately louder than the rest of the bar's own
restraint calls for: `font-size: 19px` (up from the bar's normal 15px) plus a
two-layer `text-shadow` glow (tight 8px + wide 14px halo, matching each key's
own color). A locked modifier key is more urgent than a passive status icon,
worth breaking the "everything the same size, no glow" convention for. Still
no filled background block, per the earlier explicit ask -- the glow carries
the emphasis instead of a solid fill.

## 2026-08-28 (capslock/numlock icons, take two -- simpler glyphs)

First attempt (`md-caps_lock`/`md-numeric`) didn't land well visually. Swapped
for simpler, more minimal glyphs instead of another detailed Material Design
icon: capslock is now U+21EA (⇪, "UPWARDS WHITE ARROW FROM BAR") -- the actual
ISO keycap symbol printed on real physical Caps Lock keys, standard Unicode
rather than a Nerd Font PUA glyph, so no font-coverage risk at all. Numlock is
`fa-hashtag` (`f292`, a plain `#`) instead of a cluttered "123" icon at bar
size -- clean, single-glyph, immediately reads as "numbers" without the visual
noise a multi-digit icon has this small.

## 2026-08-28 (capslock/numlock: icons instead of "CAPS"/"NUM" text)

Was `"format": "{name} {icon}"` with a shared locked/unlocked icon pair
(`format-icons`) -- per `man waybar-keyboard-state`, that icon pool is the same
set for every key ("the same set of icons is used for number, caps, and scroll
lock"), so simply dropping `{name}` would've left capslock and numlock showing
the *identical* generic lock glyph, impossible to tell apart without the text.

Real fix needed distinct icons per key, not just fewer characters. `format`
turns out to also accept a per-key object (confirmed in the same man page:
`{"numlock": ..., "capslock": ..., "scrolllock": ...}`), so each key now gets
its own hardcoded, purpose-specific icon instead of routing through the shared
locked/unlocked pool at all: `md-caps_lock` (`f0a9b`) for capslock,
`md-numeric` (`f03a0`) for numlock -- both verified present in the installed
font via `fc-query` first. Lock state is still conveyed by color exactly as
before (Yellow/Teal when locked, dim gray when unlocked -- that CSS was
untouched and already independently verified working in an earlier pass), just
no longer duplicated in a text label too.

## 2026-08-28 (active workspace: Sapphire instead of Mauve)

Asked for a different color on the active workspace than Mauve, suggesting
Sapphire or wifi's color. Went with Sapphire: Mauve stays the bar's one
universal "you're pointing at something interactive" hover accent everywhere
else, so giving the workspace's own resting focused state a different hue
keeps those two meanings distinct rather than overloading Mauve for both.
Also ties it into the blue "connectivity" family already established for the
network module (Sapphire = ethernet, Sky = wifi) instead of an arbitrary new
hue. Text color and underline both switched together.

Verified live: pixel-searched the workspace area after switching to
workspace 1, found Sapphire at the number glyph (y13-14/23-24) and the
underline (y32-33), zero Mauve remaining there.

## 2026-08-28 (workspace numbers: one shared container, not N separate buttons)

`#workspaces` (the group wrapper) already had the shared pill treatment every
other module gets -- dark background, Mauve hairline border -- but each number
button *also* had its own smaller background-color and border-radius layered
on top, which read as "several small buttons sitting inside a pill" instead of
one unified group. Removed the per-button background/radius entirely; numbers
now sit directly in the one shared container. Colors, spacing, and the
hover/focused underline accent from the previous change are all untouched --
this was specifically about the idle-state look, not a redesign of the states
themselves.

Verified live: pixel-scanned the workspace area's background after reload,
found one consistent dark tone throughout (no lighter per-button patches
standing out), while the Mauve underline (y32-33) and number glyph (y13-24)
from the previous change both still render correctly.

## 2026-08-28 (workspace switcher: fixed a real toggle bug, added an underline accent)

**Bug**: pressing `$mod+1` while already on workspace 1 jumped back to whatever
workspace you'd been on before -- an alt-tab-style toggle, not "go to/stay on
workspace 1." Root cause: `workspace_auto_back_and_forth yes`, added earlier this
session as a deliberate feature ("like alt-tab for workspaces"). Reverted --
removed the line entirely rather than setting it to `no` explicitly, since `no`
is sway's own documented default (`man 5 sway`: "Default is no"). Verified with
the exact reported reproduction: switched to workspace 1, then repeated the same
switch command -- workspace 1 stayed focused both times (previously the second
call would have jumped to workspace 2).

**Look**: added a 2px underline accent to hover/focused workspace buttons --
translucent Lavender on hover, solid Mauve when focused, same colors already in
use, just a second visual cue (like an active browser/editor tab) on top of the
existing bold-colored-number treatment. Widened button padding one notch (7px ->
8px) so the underline doesn't read as cramped. A transparent `border-bottom`
placeholder on the idle state reserves the same 2px vertical space always, so
the chip doesn't visibly shift height the moment an underline actually appears.
Verified live: pixel-searched after switching to workspace 1, found a solid
~40px-wide horizontal Mauve line at the chip's bottom edge (y32-33), distinct
from the small number-glyph pixels above it (y13-24) -- confirms a real
underline, not just a coincidental color match.

## 2026-08-28 (caffeine mode now actually survives a reboot)

Caffeine mode silently reset to off on every reboot regardless of what it was
left at. Root cause: `swayidle.service` is `enabled` (`WantedBy=default.target`,
confirmed via `systemctl --user is-enabled`), so systemd's user manager
auto-starts it at every login *on its own* -- completely independent of sway.
The old `exec systemctl --user restart swayidle.service` line in `sway/config`
had no way to know caffeine had been left on, so it just reasserted "start"
every time.

Fixed with a persisted marker file, `~/.local/state/caffeine/enabled`.
`caffeine-toggle.sh` now writes/removes it alongside stopping/starting the
service. New `scripts/.local/bin/swayidle-startup.sh` -- what sway's `exec`
line calls now instead of the bare `systemctl restart` -- reads the marker at
startup and is the single source of truth for swayidle's state: stops the
service if caffeine was left on (overriding whatever systemd's default.target
just auto-started), otherwise does the same restart this line always did.

Verified the actual failure mode end to end rather than trusting the fix on
paper: toggled caffeine on, manually replayed what systemd's auto-start would
do at the next login (`systemctl --user start swayidle.service`), confirmed
the service came back active exactly as it incorrectly would pre-fix, then ran
the new startup script the way sway's `exec` line would and confirmed it
correctly stopped it again. Verified the off case and `caffeine-status.sh`'s
reporting through a full toggle sequence too. No literal reboot was performed
to avoid disrupting the live session -- this rests on an exact functional
simulation of the real startup sequence.

## 2026-08-28 (workspace/capslock/numlock: text color instead of a filled block)

Active workspace and locked capslock/numlock indicators used a solid
background-color fill + dark text for contrast. Asked to keep the background
neutral and just recolor the text/number instead. Same hues kept throughout
(Mauve for the active workspace, Yellow for capslock, Teal for numlock) --
just moved from `background-color` fill to `color` text, with `font-weight:
800` added to each so the now-unfilled state still reads as emphasized rather
than losing prominence entirely.

Verified the workspace change live: pixel-searched for Mauve in the
workspace region after reload, found a small ~10-pixel cluster sized like a
single bold glyph (the old filled-block version would have produced hundreds
of hits across a whole chip) -- confirms text-only rendering, not a background
block. Tried to verify capslock the same way but `wtype -k Caps_Lock`'s
synthetic key press doesn't actually toggle the real lock LED state
(`/sys/class/leds/*capslock*/brightness` stayed at 0 through it) -- a testing-tool
limitation, not something to chase further, since capslock/numlock use the
exact same CSS mechanism (state selector + `color` instead of
`background-color`) already confirmed working for the workspace case.

## 2026-08-28 (icons that never actually changed state: volume mute, brightness, wifi signal)

Volume's mute icon and its low-volume tier icon were the literal same codepoint
(`f026`, FontAwesome's `volume_off`/`volume_x`/`volume_xmark` -- confirmed via
nerd-fonts' own glyphnames.json that all three names alias to one codepoint), so
muting while already at low volume showed no visible change at all, and even at
higher volume the "off" icon read ambiguously close to the low-tier one. Backlight
had a single static sun icon the whole time -- no tiering existed at all. The
main waybar network pill's wifi icon was likewise a single static glyph, never
reflecting signal strength (only the wifi *picker* dropdown had tiered icons,
added earlier -- the always-visible bar pill never did).

Switched volume to a full, consistent Material Design Icons set instead of
patching around FontAwesome's ambiguity: `volume_low`/`volume_medium`/`volume_high`
for the tiers, `volume_mute` (a genuinely different codepoint, `f075f`) for muted.
Backlight gained a real 5-tier `format-icons` (`brightness_1`..`brightness_5`,
`f00da`-`f00de`). Network's `format-wifi` now uses `{icon}` against the same
5-tier wifi-strength set (`wifi_strength_outline`/`_1`/`_2`/`_3`/`_4`) already
verified for the wifi picker, so the bar pill and the picker's icons finally
match instead of the bar staying static.

Caught a real hallucination while researching this: an earlier WebFetch summary
of nerd-fonts' glyphnames.json invented `fa-volume_mute` at `f131` -- sounded
completely plausible, wasn't real. Downloaded the actual JSON directly to the
machine and grepped it myself before trusting anything this time (`curl` +
`python3 -c "import json..."` against the real 545KB file) -- that's also just a
more reliable method going forward than relying on a small model's summary of a
huge file, independent of this specific miss. Every codepoint used here was
independently confirmed present in the installed font via `fc-query` afterward,
same discipline as everywhere else in this repo.

Verified all three live, not just "JSON parses": muted vs unmuted at the same 65%
volume now render two clearly different glyph shapes (screenshotted, rendered as
ASCII brightness maps to compare, confirmed genuinely different silhouettes, not
just eyeballed); brightness at 10% vs 90% likewise render distinguishably
different icons (fewer vs more visible sun-rays). Wifi's tiered icon couldn't be
forced to a specific signal strength for a live A/B test the same way (real
hardware, real signal), so that one rests on the codepoint verification plus a
clean waybar reload with no errors, not a live visual diff.

Battery was checked too and turned out already correct -- its `format-icons`
(`battery_empty` through `battery_full`, 5 genuinely distinct FontAwesome
codepoints) never had this bug, confirmed by inspecting the config before
assuming it needed the same fix.

## 2026-08-28 (cursor theme was never actually configured anywhere; wofi hover-cursor investigated)

User reported the cursor doesn't turn into a pointer hovering over entries in the
WiFi/Bluetooth pickers. Checked `man wofi`/`man wofi-style` (well, the actual
`wofi.5`/`wofi.7`/`wofi.1` man pages -- there's no separate wofi-style one) for any
"cursor" mention at all: zero hits anywhere in wofi's own documentation. This
matches an already-documented finding from this repo's own history (the power-menu
build): "no CSS cursor support" in wofi's `--dmenu` mode.

Before accepting that at face value again, checked something adjacent that turned
out to be a real, separate, worthwhile gap: **no cursor theme was configured
anywhere on this system at all** -- not in any env var (`XCURSOR_THEME` was
entirely absent, only `XCURSOR_SIZE=24` existed from some other default),
not in `sway/config` (no `seat ... xcursor_theme` line existed), not in
`gtk-3.0/settings.ini` or `gtk-4.0/settings.ini` (`gtk-cursor-theme-name` was
never set). `/usr/share/icons/default` already resolves to Adwaita
(confirmed: `Inherits=Adwaita` in its `index.theme`), so a sane default cursor
theme was always *available*, just never explicitly told to anything. Fixed
with `seat seat0 xcursor_theme Adwaita 24` in `sway/config` and
`gtk-cursor-theme-name=Adwaita` / `gtk-cursor-theme-size=24` in both GTK
settings files.

**Tested whether this fixes the actual reported issue, rather than assuming**:
launched wofi fresh after `swaymsg reload` and checked its real environment
(`/proc/pid/environ`) -- still no `XCURSOR_THEME` there, meaning sway's
env-var export for the seat's cursor theme apparently only happens at sway's
own actual startup, not on a soft reload (same class of caveat this repo
already has documented for plain `exec` lines not re-running on reload --
will take full effect after next login, not before). The `gtk-cursor-theme-name`
half should already apply immediately though, since wofi is a real GTK3 app
(confirmed via `ldd`) reading `gtk-3.0/settings.ini` fresh on every launch, no
caching involved.

**The actual "no pointer on hover" complaint is a separate thing from theme
configuration, and isn't fixed by any of this**: a cursor theme controls which
glyph set gets used for whatever shape is requested, not whether a shape change
gets requested in the first place. If wofi's dmenu list rows never ask the
compositor for a "pointer" cursor on hover (which is what "no CSS cursor
support" means), a correctly-configured theme changes nothing about that --
there's no shape-change request to render *from* that theme. Real, structural
wofi limitation, same class as the missing hover-tooltip found earlier -- not
fixable through config here. The honest options: live with it (matches the
rest of this bar's wofi-based UI language), or switch the picker backend to
something with fuller cursor support (e.g. rofi) at the cost of visual
consistency with everything else that already matches wofi's theme.

## 2026-08-28 (Bluetooth gets its own picker; WiFi picker no longer shows it)

Four asks in one go: WiFi's menu shouldn't show Bluetooth actions, keyboard focus
should land in the search box automatically, Bluetooth should get "the same modal
approach" with its own unique options (not WiFi's), and the connected entry should
read as more than just a different text color.

**Keyboard focus**: tested this directly before assuming it needed a fix --
launched the picker with zero clicks, typed `wtype "Maha"` into it, screenshotted
before/after. ~7800 pixels differed in the content region, confirming the typed
text reached wofi's search box and filtered the list immediately. This already
works, nothing to change.

**WiFi menu, Bluetooth-free**: `wifi-picker.py` now monkeypatches
`create_other_actions` too (previously only `get_wofi_highlight_markup` and
`get_selection`) to drop the Bluetooth toggle entry by `Action.func` identity
(`is not nmdm.toggle_bluetooth`) before it ever reaches the menu.

**Bluetooth picker**: new `scripts/.local/bin/bluetooth-picker.py`, same modal
approach as the WiFi one (wofi --dmenu, category colors) but fully self-contained
on `bluetoothctl` rather than wrapping a third-party tool -- checked first, and
the only wofi/dmenu-adjacent Bluetooth picker that exists at all is a 3-year-stale
rofi-specific AUR package, not worth the dependency over ~180 lines. Verified
every `bluetoothctl` subcommand against this machine's real bluez (5.87) before
writing anything against it -- caught that `paired-devices` isn't a valid command
in this version (`devices Paired` is), and confirmed `--timeout n scan on`
works non-interactively. Menu: power toggle, bounded 8s scan (relaunches itself
after, same self-relaunch pattern upstream networkmanager_dmenu uses for its own
rescan), Bluetooth Manager shortcut, paired devices (click connects/disconnects),
and -- added after noticing the "nearby" color was defined but nothing used it,
which would've made "Scan for Devices" a dead button -- devices bluez has seen
but not paired with yet, click to pair+trust+connect in one go. Every
`bluetoothctl` call bounded with a timeout that's now caught centrally in `run()`
(returns an ordinary failed result instead of an uncaught traceback) since
connect/pair/disconnect can all hang waiting on a device that needs interactive
PIN confirmation, which has nowhere to go in a dmenu flow -- documented as a real
limitation (falls back to suggesting Bluetooth Manager) rather than silently
dropped. waybar's `bluetooth` on-click now points here; deleted the now-fully-
superseded `nwg-bar/bluetooth.json`.

**Connected-entry border**: Pango `span` markup has no border attribute at all
(checked: foreground/background/underline/strikethrough/weight/style/size exist,
border does not) -- a literal CSS-style border around the connected entry isn't
achievable through this rendering path. Closest honest approximation, applied to
both pickers: a "┃ " heavy-vertical-line prefix inside the same highlighted span,
same idea as an active-indicator sidebar tick in a lot of TUI/statusline designs,
layered on top of the existing filled-background highlight rather than replacing
it.

## 2026-08-28 (Wi-Fi picker: color-coded rows -- networks vs saved vs commands)

Networks, saved connections, and commands (Rescan/Enable/Disable/etc.) all
rendered identically in the wofi menu -- upstream `networkmanager-dmenu` only
colors the single active/connected line, everything else is plain default text.
Couldn't fix this via config.ini (no per-category color hook exists there --
checked the tool's actual config schema first, not just assumed), so wrote
`scripts/.local/bin/wifi-picker.py`, a themed wrapper waybar now calls instead of
`networkmanager_dmenu` directly.

Loads the real installed script via `importlib` and monkeypatches exactly two
functions (`get_wofi_highlight_markup`, `get_selection`) rather than forking the
whole ~1500-line file -- all real NetworkManager interaction still runs upstream's
own maintained code. Colors: Sky for an actual network (matches the wifi icon's
own color elsewhere in the bar), Peach for a command, Teal for a saved connection
-- detected via `Action.func` identity plus the `:SAVED` name suffix upstream
already uses internally, both real signals the tool relies on for its own logic,
not incidental strings I'm guessing at.

Hit a real, worth-remembering bug while verifying this: `importlib.util.
spec_from_file_location` returns `None` (not an error) when it can't infer a
loader for a file with no `.py` extension, which `/usr/bin/networkmanager_dmenu`
is -- failed one line later with a confusing `'NoneType' object has no attribute
'loader'`. Fixed with an explicit `SourceFileLoader`.

Second, more confusing bug while testing: a background-launched wofi process
reliably vanished by the time a *separate* tool call checked on it, even under
`setsid`, producing a false "colors aren't rendering" result from a screenshot of
a stale/empty window. Real cause: this remote session's execution environment
doesn't preserve backgrounded processes across separate tool calls the way an
actual terminal session would. Fix for testing this class of thing here: launch,
wait, and screenshot all within one single call -- retested that way and
confirmed Sky/Mauve/Teal all render correctly in the live window via pixel
search, matching what direct instrumentation of the patched functions had
already shown (correct markup, correct wofi command with `-m` for pango markup).

## 2026-08-28 (waybar's network pill: dropped the visible signal percentage too)

Follow-up: the "%" the user didn't want turned out to be on the always-visible
waybar pill itself (`format-wifi`), not the wofi dropdown from the previous
entry -- two different places both showing signal info, only one had been fixed.
`format-wifi` went from `"  {essid}  {signalStrength}%"` back to `"  {essid}"`.
Left `tooltip-format-wifi` untouched -- it already has the full detail (signal%,
dBm, frequency, IP, gateway) and, unlike wofi's dmenu list, waybar's tooltips are
real GTK tooltips that actually work on hover. So the bar now genuinely has the
"just the name, full detail on hover" behavior that wofi's list couldn't deliver.

## 2026-08-28 (Wi-Fi picker UI: icons instead of signal-strength text)

Follow-up on the Wi-Fi picker from earlier today: wanted the list to just show
network names, not signal%/bars text, with strength conveyed by icon instead
(reads faster, takes less horizontal space) -- plus wanted full detail
available on hover.

Did the icon part: `format` went from `{name}  {sec}  {bars}` to
`{icon}  {name}`, and set `wifi_icons` to the 5-tier Material Design
wifi-strength glyphs (`networkmanager-dmenu` already ships a default set of
these in its own example config, just commented out) -- verified each of the
5 codepoints (`U+F092F` through `U+F0928`) is actually present in the
installed font via `fc-query`, same discipline as every other icon in this
repo, rather than trusting the upstream default blindly.

Couldn't do the hover-detail part -- checked wofi's actual capabilities first
rather than assuming: its dmenu list has no per-item tooltip support at all,
nothing to hook into. Said so plainly rather than silently dropping that half
of the request or pretending a workaround exists. The list is icon+name only
now; full detail (exact %, security type) isn't surfaced anywhere in this UI as
a result, which is the real tradeoff of asking for a compact list.

## 2026-08-28 (real Wi-Fi picker instead of the nwg-bar On/Off/Settings popup)

Wanted: click the network icon, see available networks, pick one, get prompted
for the password if it needs one, connect. `nwg-bar`'s wifi.json couldn't do any
of that -- confirmed (again, same root cause as the volume popup fix earlier)
that it's a static button grid with no dynamic content support at all, reading
its Go source. Architecturally impossible there, not a config problem.

Replaced with `networkmanager-dmenu` (official `extra` repo, not AUR) --
scan/connect/password-prompt/on-off-toggle/nm-connection-editor-shortcut all in
one menu, using `wofi --dmenu` as its backend. Read the tool's actual Python
source before trusting it: confirmed real, dedicated wofi support (not just
generic dmenu-protocol compatibility) -- it detects `wofi` specifically and
appends wofi's own `-P`/`--password` flag for the passphrase prompt (masks
input), plus has wofi-specific highlight markup for the connected network.

Given this repo's history of real, confirmed wofi `--dmenu` bugs (the power-menu
work a while back -- no CSS cursor support, `--columns` capped at 2, etc.),
smoke-tested `wofi --dmenu` here first rather than assuming it'd just work:
piped a sample network list into it, screenshotted, and confirmed a normal
solid popup rendered center-screen with no issue. Those earlier bugs turned out
to be specific to forcing a *button-grid* layout through `--dmenu` -- a plain
vertical scrolling list (what this tool actually does) hits none of them.

Config: `networkmanager-dmenu/.config/networkmanager-dmenu/config.ini` (new stow
package), `dmenu_command = wofi`, Mauve highlight to match the rest of the bar.
Waybar's `network` module `on-click` now runs `networkmanager_dmenu` directly
instead of the old `nwg-bar -t .../wifi.json ...` invocation. Deleted
`nwg-bar/.config/nwg-bar/wifi.json` -- fully superseded, nothing else referenced
it.

**Not yet installed on the live machine** -- `networkmanager-dmenu` needs `sudo
pacman -S networkmanager-dmenu`, this session has no `sudo`. Everything here is
verified as far as it can be without the actual binary present (config syntax,
waybar JSON validity, the wofi backend smoke test, reading the tool's real
source for wofi support) but the actual end-to-end click-to-connect flow is
unverified until it's installed and clicked for real.

## 2026-08-28 (color pass, part 5: date color, take three)

Sky (matching network.wifi exactly) was rejected as a literal duplicate. Tried
Sapphire next -- still a cool cyan-blue like Sky, close enough in the same "family"
that it still read as basically the same color at a glance. Landed on Flamingo: a
genuinely different hue (warm coral, not blue at all), so there's no ambiguity with
wifi, and it pairs as a warm/cool contrast against time's Lavender instead of two
blues sitting side by side.

Verified live: pixel-clustered date/wifi/time after reload -- Flamingo/date at
x927-1078, Sky/wifi at x1151-1354 (no overlap in position or color), Lavender/time
at x830-898 immediately to date's left, unchanged.

Also hit the remote session's connection dropping mid-verification on the previous
attempt (Sapphire) -- the CSS change had already landed and waybar had already
reloaded clean before the drop, confirmed by grep once the connection came back,
but the pixel-screenshot step and this commit hadn't happened yet. Nothing was
lost, just delayed to this entry.

## 2026-08-28 (color pass, part 4: clock reorder/recolor, docker count -> white)

Follow-up feedback on part 3: Rosewater on the date "doesn't look good", and asked
for the time to sit to the left of the date instead of the right.

- Swapped `modules-center` to `["clock#time", "clock"]` -- time first, date
  second. The negative margin that pulls the pair visually together (offsetting
  the bar's own 5px inter-module spacing) moved from `clock#time` to `#clock`
  accordingly, since it's the second element now that needs to pull left toward
  the first, not the other way around.
- Date recolored Rosewater -> Sky, matching the wifi module's color and the
  time's existing Lavender rather than the pale pink that wasn't landing well.
- Docker's container count is now white (Catppuccin's Text color, `#CDD6F4` --
  kept consistent with the theme rather than a stark pure `#FFFFFF`) instead of
  the running/idle Green-or-gray split from the previous pass. That state signal
  didn't disappear, it just moved: the `running`/`idle` class still exists and
  still drives the pill's border-color tint, same as before, just no longer
  duplicated in the count's own text color.

Verified live: reloaded, screenshotted, pixel-clustered Sky and Lavender --
Lavender (time) lands first at x830-898, Sky (date) right after at x927-1078,
distinctly separate from the network module's own Sky wifi text further right
(x1124-1327), confirming the reorder and the reuse aren't colliding into one
cluster.

## 2026-08-28 (color pass, part 3: battery charge states, clock split, docker/volume rework)

- **Battery**: only had colors for the two emergency thresholds (warning/critical)
  plus charging -- the normal "healthy, running on battery" state (`Discharging`,
  confirmed via `cat /sys/class/power_supply/BAT1/status`) fell through to plain
  silver. Added `#battery.discharging` (Green) and `#battery.full` (Teal, topped
  off and plugged in) using the `#battery.status` classes waybar derives from the
  kernel's power_supply status file (`waybar-battery(5)`) -- now every real charge
  state has its own color: Green healthy, Yellow charging, Teal full, Peach warning,
  Red critical. Placed before the existing warning/critical/charging rules in the
  stylesheet since they share selector specificity -- source order is what makes
  the low-battery colors win when both a status and a capacity-state class apply
  at once.
- **Pulseaudio**: Pink -> Maroon. Asked for something "dark/dominating" instead of
  a pastel -- Maroon is deep and grounded, distinct from Yellow on backlight right
  next to it, and its other use (bluetooth.on) sits in the opposite group so there's
  no adjacency clash.
- **Clock**: date and time are now two different colors (Rosewater / Lavender).
  First attempt used two `{:...}` placeholders in one format string with inline
  Pango spans -- waybar rejected it outright ("invalid arg-id in format string"),
  confirming the clock module only accepts one datetime placeholder per instance.
  Real fix: split into two module instances, `clock` (date, full pill) and
  `clock#time` (time, plain floating text next to it, no background of its own) --
  same "boxed pill + adjoining plain-colored text" pattern network/network#speed
  already established, not a new one.
- **Docker**: icon is now a constant Blue (was tied to running/idle state before),
  count switches Green/gray depending on whether anything's actually running --
  colored independently via inline Pango spans in `docker-status.sh` rather than
  one flat color for the whole label. The `running`/`idle` class still exists on
  the module, now driving a border-color tint on the pill instead of duplicating
  the count's own color signal.

Caught one real bug while writing this: a code comment mentioning the literal
path `power_supply/*/status` broke waybar's CSS parser outright (`'/*' in comment
block` at style.css:288) -- the `*/` inside that path silently closed the CSS
comment early. Waybar wouldn't even start until this was reworded. Also had to
rebuild `/tmp/pngdecode.py` a second time -- a mid-session connection drop wiped
`/tmp` entirely, same as every other time this has come up.

Verified every color live: reloaded, screenshotted, pixel-clustered all six new
colors against their expected x-position in the bar (clock date/time correctly
split into adjacent clusters at x834-985/x1016-1084, battery's new Green at
x1795-1846 near the power button, docker's Blue icon narrowed to just x343-355
now that the count isn't also blue, pulseaudio's Maroon confirmed distinct from
backlight's Yellow right beside it).

## 2026-08-27 (color pass, part 2: every remaining module gets its own hue)

Finished the "bar is too monochrome" pass -- clock, backlight, pulseaudio, docker,
and bluetooth's idle-but-on state were all still plain silver (`#CDD6F4`), the only
modules left without an identity color after the network pass. Picked with color
psychology in mind rather than arbitrarily:

- `clock` -> Rosewater. Glanced at constantly, so it gets the calmest, warmest hue
  rather than anything that reads as a status/alert.
- `backlight` -> Flamingo. Warm glow tone for light/comfort, deliberately not the
  Yellow already spoken for by capslock/battery-charging so brightness doesn't
  visually compete with those "heads up" moments.
- `pulseaudio` -> Pink. Audio is the most expressive/personal control in the bar,
  so it gets the most vivid hue left in the palette.
- `custom/docker` -> Blue when containers are actually running (matches Docker's
  own brand blue), dim gray when idle -- previously always showed the same static
  color regardless of whether anything was running. Needed a real script change,
  not just CSS: `docker ps -q | wc -l` piped straight into `format` had no way to
  carry a class, so wrote `scripts/.local/bin/docker-status.sh` (same
  `{"text","class","tooltip"}` JSON pattern as `caffeine-status.sh`) and switched
  the module to `"return-type": "json"`.
- `bluetooth.on` -> Maroon. This is the "powered on, nothing connected" state --
  was falling through to plain silver before, same gap as everything else here.
  Distinct from `.disabled` (gray) and `.connected` (green).

Verified every state live, not just visually glanced at: screenshotted and
pixel-searched for each of the six colors (four resting states plus docker's two),
confirming each cluster lands at the module's actual x-position in the bar (clock
dead center at x834-1084, bluetooth in the left group at x469-478, etc.). Docker's
`.running` state needed an actual running container to verify, so spun up
`docker run --rm -d alpine sleep 20` as a self-cleaning test -- confirmed the Blue
cluster appears at x343-376 while it's up, and `docker ps -a` shows nothing left
over once it exits on its own.

## 2026-08-27 (network module: color, signal strength, richer tooltip)

First piece of the wider "the bar is too monotone" color pass, scoped to `network`/
`network#speed` since that's what got asked about. Read `man waybar-network` before
touching anything -- it documents state-based CSS classes (`#network.wifi`,
`#network.ethernet`, `#network.disabled`, `#network.disconnected`, `#network.linked`)
and a full set of format placeholders that weren't being used at all before
(`{signalStrength}`, `{signaldBm}`, `{frequency}`, `{gwaddr}`, `{cidr}`).

- `#network.wifi` -> Sky `#89DCEB`, `#network.ethernet` -> Sapphire `#74C7EC` (same
  blue family since both mean "connected", distinct enough to tell wifi from wired
  at a glance), `#network.disabled` (rfkill-blocked) -> the same dim gray every other
  "off" state in the bar already uses. `#network.disconnected` (red) was already
  there and untouched.
- `format-wifi` now shows signal strength inline (`{essid}  {signalStrength}%`)
  instead of just the SSID.
- Tooltip went from nothing useful to real diagnostics: SSID/signal/dBm/frequency
  for wifi, interface/IP/gateway for ethernet, explicit disabled/disconnected text.
- `network#speed`'s down/up arrows are now two different colors via inline Pango
  markup (`<span color='...'>`, confirmed supported: `man waybar` -> "MODULE FORMAT"
  section) -- green for download, peach for upload -- rather than one flat color for
  both directions.

Verified for real, not just "JSON parses": reloaded waybar live, screenshotted with
`grim`, and pixel-searched the render (had to rewrite `/tmp/pngdecode.py` from
scratch again -- it's `/tmp`, doesn't survive a session/reboot, no PIL/imagemagick
available to install without sudo). Found Sky-colored pixels exactly where the
`network` module sits (x1121-1307), and two separate color clusters in the speed
module's x-range -- green at x1376-1444 (download), peach at x1495-1562 (upload) --
confirming the Pango spans render as two colors, not one blended block. The
`network.ethernet` rule can't be live-verified the same way (this machine's on wifi,
not ethernet, right now) -- taken on the man page's word that the class exists,
same discipline as everywhere else in this repo, just flagged as unverified live.

## 2026-08-27 (scroll was flooding waybar, and briefly drove volume to 1494%)

User reported scroll-to-adjust "wasn't working" on the volume/brightness pills.
`/tmp/waybar.log` had 249 lines of `Connection failure: Connection terminated` and
`Value "" of hint "value" could not be parsed as type "int"` -- real evidence, not a
guess. Root cause, found in `man waybar-pulseaudio`/`man waybar-backlight`: custom
`on-scroll-up`/`on-scroll-down` "replaces the default behaviour", and neither module
had `smooth-scrolling-threshold` set (default 0). Touchpads emit continuous
fractional scroll deltas, not discrete ticks, so with the threshold at 0 every
micro-delta from one scroll gesture fired the script separately -- dozens of
concurrent `pactl`/`brightnessctl`/`notify-send` processes within milliseconds,
flooding mako's D-Bus connection. Fixed with `"smooth-scrolling-threshold": 1` on
both modules.

Reproducing the flood manually (30 concurrent script calls) also caught a second,
more serious bug: `pactl set-sink-volume ... +5%` doesn't clamp at 100% -- the burst
drove the sink to **1494%**. Confirmed nothing was actually playing at the time
(`pactl list sink-inputs short` was empty), so nothing got physically blasted, but
it would have been genuinely dangerous if something had been. `brightnessctl` does
self-clamp (tested: `set 1000%` lands at exactly 100%), so brightness only had the
flood risk, not an overdrive risk. Fixed both scripts with `flock`-serialized
read-compute-apply, and `volume_osd.sh` now computes and clamps its own 0-100
target instead of trusting pactl's relative math. Re-ran the identical 30-call
burst after the fix: lands exactly at the 100%/0% boundary, zero waybar log errors.
Volume/brightness were reset back to their pre-test values (50%/5%) afterward.

## 2026-08-27 (volume/brightness: real sliders and device selection, not nwg-bar buttons)

The volume popup's Vol-/Vol+ buttons "didn't work" -- tested the underlying `pactl`
commands directly first (`env pactl set-sink-volume @DEFAULT_SINK@ -5%`, confirmed
90%->85%, worked fine), so the bug wasn't the command. Read `nwg-bar`'s `launch()`
in its Go source instead: it fires `glib.TimeoutAdd(150, gtk.MainQuit)` after *every*
click, so the whole popup closed ~150ms after each Vol-/Vol+ press -- no way to make
several incremental adjustments without reopening the menu each time. Root cause was
the widget, not the command: `nwg-bar` only has buttons (no scale/slider in its JSON
schema at all), and volume/brightness are drag-to-a-value interactions.

Replaced both:

- `pulseaudio` waybar module: click = mute/unmute, right-click = `pavucontrol` (real
  drag sliders, plus Output/Input device tabs -- microphone selection included, for
  free), scroll = +-5%. `pavucontrol` was already installed and already renders in
  Catppuccin Mocha (the GTK3 theme is applied system-wide via `gtk-3.0/settings.ini`),
  so no new styling work was needed.
- `backlight` waybar module: click = a new script, `scripts/.local/bin/brightness-slider.sh`,
  wrapping `zenity --scale --print-partial | while read v; do brightnessctl set
  "${v}%"; done` -- `--print-partial` streams every drag frame, so it's a real-time
  slider, not a set-once dialog. Needs `zenity` (added to `packages/pacman.txt`,
  official `extra` repo -- **not yet installed on the live machine**, this session
  has no `sudo`: `sudo pacman -S zenity`).
- Deleted `nwg-bar/.config/nwg-bar/volume.json` -- the button-popup it drove is gone.
- `sway/.config/sway/scripts/volume_osd.sh` gained a `mute-toggle` mode (used by both
  the waybar click and the `XF86AudioMute` key, replacing an inline `pactl && notify-send`
  one-liner that had drifted out of sync with the script) and now auto-unmutes before
  applying a volume delta, so scrolling/raising always changes what you actually hear.
  Added `XF86AudioMicMute` (`pactl set-source-mute @DEFAULT_SOURCE@ toggle`) -- there
  was no microphone-mute keybinding before this.
- `brightness_osd.sh`'s scroll path is unchanged in behavior, just now also wired to
  the waybar `backlight` module's `on-scroll-up`/`on-scroll-down` (previously those
  called raw `brightnessctl` directly, with no OSD notification at all).

Verified end to end with `sh -c` invocations matching exactly what waybar itself runs
(not just running the scripts directly): mute-toggle round-trips correctly
(`Mute: no` -> `yes` -> `no`), scroll volume goes 90%->85%, scroll brightness goes
0%->5%, `pavucontrol` resolves on `$PATH`. `brightness-slider.sh` itself needed a
`stow -R scripts` to actually land the new symlink in `~/.local/bin/` -- caught this
because the first `env` test of the exact waybar-invoked absolute path 404'd until
the restow.

## 2026-08-23 (same nwg-bar treatment for volume/wifi/bluetooth/docker -- found the tilde bug again)

Extended the power-menu pattern to four more waybar modules, reusing `nwg-bar` +
the same `style.css` (same glass-card look) rather than inventing a new mechanism per
module:

- `custom/docker` -> **Stats** (`kitty -e docker stats`), **Stop All** (a new wrapper
  script, `scripts/.local/bin/docker-stop-all.sh` -- `$(docker ps -q)` needs a real
  shell, which nwg-bar's `exec` never provides, so this couldn't be inlined in the
  JSON the way Stats could)
- `network` -> **Wi-Fi On/Off** (`nmcli radio wifi on|off`), **Settings**
  (`nm-connection-editor`)
- `bluetooth` -> **BT On/Off** (`bluetoothctl power on|off`), **Manager**
  (`blueman-manager`)
- `pulseaudio` -> **Mute**, **Vol -/+** (`pactl ...`), **Mixer** (`pavucontrol`)

Icons: none of these had bundled SVGs the way the power actions did, but `nwg-bar`'s
`createPixbuf()` (checked the source again) falls back to the system icon theme by
name when the icon string isn't an absolute path -- used standard freedesktop
`-symbolic` names (`audio-volume-high-symbolic`, `network-wireless-symbolic`,
`bluetooth-symbolic`, etc.), all confirmed present in the installed Adwaita theme
before using them, same discipline as verifying Nerd Font glyphs elsewhere. No new
icon assets bundled in this repo.

**Found the exact same class of bug again, in a new place**: waybar's `on-click`
strings used `~/.config/nwg-bar/wifi.json` for the `-t`/`-s` flags. Tested it the same
way as the Lock bug (no-shell invocation via `env`) before trusting it, and found
`nwg-bar`'s own flag parsing doesn't expand `~` either -- worse, it doesn't even
detect it isn't an absolute path the way it does for the `icon` field, so it
concatenated it onto its default config directory and produced a nonsensical path
that failed outright (`open .../nwg-bar/~/.config/nwg-bar/volume.json: no such file or
directory`). Fixed by using absolute paths in all four `on-click` strings, same as
the earlier Lock fix. Re-tested all four (`env nwg-bar -t /home/yash/... -s
/home/yash/...`) and confirmed each loads its correct item count with no errors.

## 2026-08-23 (nwg-bar robustness audit: found and fixed a real "Lock silently does the wrong thing" bug)

Asked to make sure the power button is robust and has no surprises, now that `nwg-bar`
is actually installed. Tested it for real rather than just checking it launches:

- **The Lock button would have shown a bare, unstyled swaylock screen instead of the
  configured one, with no error to explain why.** Read `nwg-bar`'s own Go source
  (`launch()` in `tools.go`): it calls `exec.Command()` directly on the split command
  string, with no shell involved at all -- so `~` in `swaylock -C
  ~/.config/sway/lockconfig` is never expanded, unlike every other place this exact
  command appears in this setup (sway's own `exec` keybinding, `swayidle`'s config),
  which all go through an actual shell. Verified this precisely, not just from reading
  the source: ran `swaylock -C '~/.config/sway/lockconfig'` (literal tilde, no shell,
  the exact byte string `nwg-bar` would pass) and watched it log `Found config at
  ~/.config/sway/lockconfig` immediately followed by `Failed to read config. Running
  without it.` -- swaylock treats the unexpanded tilde as a literal filename, fails
  silently, and falls back to a plain lock screen with none of the configured
  wallpaper/clock/Catppuccin colors. Fixed by using the absolute path
  (`/home/yash/.config/sway/lockconfig`) instead, and confirmed the fix with the same
  test: full config now parses line by line, wallpaper and all.

  (Incidentally locked this machine's real session for a few seconds running that
  first test, since it's genuine `swaylock` with PAM auth, not a mock -- unlocked it
  immediately afterward, no harm done, but worth knowing this class of test isn't
  fully inert.)

- Confirmed all other `exec` commands (`swaymsg exit`, `systemctl suspend/reboot/poweroff`)
  have no path/tilde dependencies, so they're not affected by the same no-shell
  behavior.
- Tested double-launching `nwg-bar` (simulating an accidental double-click on the
  waybar button): only one instance ends up running, no overlapping bars or errors.
- Swept the whole repo for leftover cruft from the wlogout/wofi iterations: no
  dangling references anywhere, `packages/*.txt` clean, and every script in the
  `scripts/` package is confirmed actually referenced from somewhere (sway config,
  waybar config, or a systemd unit) -- nothing orphaned.

## 2026-08-23 (power menu: switched tools -- wofi's dmenu mode wasn't built for this)

User feedback: alignment still off, no pointer cursor, click-outside still not
working -- fair, after five rounds of patching wofi's `--dmenu` mode, each fix
uncovered another real limitation in the same tool rather than converging:

- No CSS `cursor` property support in this GTK version (confirmed via a real GTK
  parse error, not a guess) -- can't give hover feedback via cursor shape at all in
  wofi's dmenu entries.
- `--columns` capped at 2 per row no matter the width or invocation method.
- `--hide-search` breaks entry rendering entirely when combined with `--dmenu`.
- `close_on_focus_loss` can't distinguish "clicked elsewhere" from "hovered near
  another window" while sway's `focus_follows_mouse` (global-only) is on, which it is
  by default.

Each of these is a real, separately-confirmed limitation of wofi's dmenu mode for
this specific use case (a small button-grid popup), not a config mistake -- so
continuing to patch around them wasn't going to converge. Researched purpose-built
alternatives instead of iterating further on the same tool.

**Switched to `nwg-bar`** (part of the nwg-shell project, official Arch `extra` repo --
no AUR build needed): read its actual Go source before committing to it, not just the
README --

- Real `gtk.ButtonNew()` widgets for every entry -- proper pointer-cursor hover
  behavior comes for free from GTK, unlike wofi's list/flow entries.
- Closes on `leave-notify-event` with a genuine 500ms debounce that's cancelled by
  `enter-notify-event` if the pointer comes back -- solves the "closes mid-hover"
  problem architecturally, since it's the bar's own pointer-leave event, not tied to
  sway's global focus model at all.
- Escape also closes it (`key-release-event` checking `KEY_Escape`).
- Its own default template *is* a sway exit menu (Lock/Logout/Reboot/Shutdown) --
  built for exactly this.
- One real limitation found before writing the config, not after: buttons get no
  individual CSS name/class in nwg-bar's source, so per-action accent colors (a
  different hover color for Lock vs Shutdown, like the earlier wlogout attempt) aren't
  possible here. Used one consistent Mauve accent instead, matching how most other
  waybar modules already work.

New `nwg-bar` stow package: `bar.json` (5 entries, referencing the icon SVGs the
`nwg-bar` package itself ships at `/usr/share/nwg-bar/images/` -- no icon assets
bundled in this repo) and `style.css` (same glass-card material as everywhere else:
kitty's 0.85 opacity, Mauve border/radius). Added to `packages/pacman.txt`. Removed
the wofi-based `power-menu.sh` and `power-style.css` entirely.

**Not yet verified visually** -- `nwg-bar` isn't installed on this machine and
installing it needs `sudo`, which this session doesn't have:

```bash
sudo pacman -S nwg-bar
```

Waybar's power button already points at it (`"on-click": "nwg-bar"`); it just won't
do anything until the package above is installed.

## 2026-08-23 (power menu: single row via orientation=horizontal, click-outside dropped for good)

Two things: confirmed in real use (not a synthetic test this time) that the popup was
closing whenever the pointer moved toward *any* window, not just on an actual click --
exactly the `focus_follows_mouse` interaction flagged two entries back, which my
`swaymsg`-based test hadn't actually reproduced (it forced a focus change directly,
which isn't the same as merely hovering causing one). And a request to switch from the
2-column grid to a single row with centered icons, shorter overall.

- Removed `close_on_focus_loss` for good this time. There's no way to get "click
  elsewhere closes it, hover elsewhere doesn't" out of this option while
  `focus_follows_mouse` is `yes` (sway's default, and global-only per `sway.5` -- no
  per-window override), so the honest fix here is to not use it. Dismissing is Escape
  or picking an option, matching every other wofi popup in this setup.
- Switched from `--columns 2` to `-D orientation=horizontal`: a different wofi layout
  mechanism, not subject to the 2-per-row cap `--columns` hit repeatedly in earlier
  entries. Puts all 5 icons in one row directly. Width 560->650, height 460->150 (one
  row needs far less vertical space than a 3-row grid). Verified: 649x149px against a
  requested 650x150, with all 5 tiles visible in a single centered row.

## 2026-08-23 (power menu: fit all tiles, no scrollbar, re-verified click-outside)

More feedback: not all 5 tiles were visible without scrolling, wanted the scrollbar
gone, wanted a pointer cursor on hover, and "click outside doesn't work at all" (true
-- the previous entry removed `close_on_focus_loss` entirely based on untested
reasoning about `focus_follows_mouse`).

- Width 460->560, height 280->460 -- 460px wasn't tall enough for 3 full rows of
  44px-icon tiles with 26px padding, so the third row (the 5th item) was getting cut
  off, forcing a scroll. Added `--hide-scroll` for the scrollbar itself. Verified: all
  5 tiles visible with room to spare, no scrollbar, 559x449px against a requested
  560x460.
- Tried `cursor: pointer` in CSS for the hand-cursor request -- GTK itself reported
  `Theme parsing error: 'cursor' is not a valid property name`, a real warning, not
  silently ignored. GTK3 controls cursor shape at the widget/GDK level, not via CSS,
  so this isn't fixable from the stylesheet. Removed the invalid property rather than
  leave dead CSS with a warning attached.
- **Actually tested `close_on_focus_loss` this time** instead of reasoning about it
  abstractly: opened a real window, confirmed the popup stays open with no action,
  then shifted focus to that window via `swaymsg` (simulating a genuine click
  elsewhere) and confirmed the popup closed immediately. It works correctly -- the
  previous entry's removal was based on untested theory about
  `focus_follows_mouse` that didn't hold up under an actual test. Re-added it.

## 2026-08-23 (power menu: wider, and click-outside removed for a real reason)

Two more requests: more width, and "moving the cursor away closes it" -- reported as a
bug, but it's a direct consequence of `close_on_focus_loss` (added in the previous
entry) interacting with sway's `focus_follows_mouse`, which defaults to `yes` when
unset (confirmed -- it's not set anywhere in `sway/config`). With hover-focus, moving
the mouse off the popup at all counts as losing focus, not just an actual click
elsewhere -- so the popup was closing on mere hover-away, not just clicks.

Checked whether `focus_follows_mouse` could be scoped to just this popup (`sway.5`
confirms it's a global-only command, no `for_window` equivalent) -- fixing this
properly would mean click-to-focus for the *entire* desktop, a far bigger change than
was asked for. Removed `close_on_focus_loss` instead: dismissing now works the same
way as every other wofi popup in this setup (app launcher, calculator, emoji picker)
already does -- Escape or picking an option, no click-outside.

Width 360->460 (height unchanged at 280). Verified: 459x279px against a requested
460x280.

## 2026-08-23 (power menu: bigger, no search bar, click-outside dismisses it)

Three more requests: more width and bigger buttons, remove the search bar, and close
on click-outside instead of requiring Escape.

- Width 220->360, height 320->280 (shorter now that the search bar's gone), tile
  padding 16px->26px, icon font-size 30px->44px. Verified via the same
  screenshot-and-measure approach: 359x279px against a requested 360x280.
- `close_on_focus_loss=true` (via `-D`, a real documented wofi config option, not
  guessed) makes wofi quit when it loses focus -- which is what happens when you
  click anywhere else. Confirmed the flag is actually present on the running
  process's command line; couldn't fully simulate a mouse click to test it end-to-end
  since `ydotool` isn't installed and `wtype` only does keyboard input, and installing
  a new package just for this one test wasn't worth it.
- Tried wofi's own `--hide-search` flag for the search bar first -- **broke entry
  rendering entirely** when combined with `--dmenu` in this wofi version (confirmed
  by testing side by side: identical command minus that one flag rendered the grid
  fine, with it the popup was empty). Worked around it by visually collapsing `#input`
  via CSS instead (`min-height: 0`, `opacity: 0`) -- keeps the widget functionally
  present, which avoids whatever code path the flag itself breaks, while still being
  invisible.

## 2026-08-23 (power menu: actual grid layout, not a vertical list)

Follow-up feedback: wanted the buttons in a real grid, and the popup ("too small but
kind of quite correct") nudged slightly bigger to fit one. wofi supports this
natively via `columns=`/`--columns` -- not something requiring a different tool this
time.

- Switched entries from "icon + text label" to icon-only. With text labels, columns
  rendered at uneven widths (a "Suspend" entry is wider than "Lock"), which is what
  broke the grid look initially.
- Requested `--columns 3` first. Tested it at three different popup widths (300, 400,
  700px), via both the CLI flag and an explicit `--conf` file, and it rendered as
  **exactly 2 columns every single time** -- confirmed this is a real cap in this
  wofi build (v1.5.3) for `--dmenu` mode specifically, not a sizing mistake, by also
  confirming `--columns 1` correctly renders a single column (so the setting isn't
  ignored outright, just capped above 2 here).
- Settled on `--columns 2`: 5 icons give a clean 2+2+1 grid. Verified the final
  popup's actual dimensions by screenshotting it and searching for the Mauve border
  color: 219×319px against a requested 220×320, and confirmed visually (rendered as
  an ASCII brightness map) that it's a real 2-column, 3-row grid, not another uneven
  wrap.
- Restyled `#entry` in `wofi/.config/wofi/power-style.css` for square-ish icon tiles
  (equal padding, larger icon font) now that there's no text label taking up
  horizontal space.

## 2026-08-23 (replaced wlogout with a compact wofi power menu)

User feedback on the fixed wlogout modal: wanted it transparent like kitty's terminal
(0.85 opacity) and much smaller, on the scale of a wofi popup, not a screen-spanning
modal. Tried to get there with wlogout first, hit a real architectural wall rather
than a styling problem:

- Measured (with a synthetic lime-green marker background, same technique as the
  caffeine padding fix, since the wallpaper's own colors made a plain Mauve-color
  search unreliable) that even with tiny 84px buttons, the 5 buttons still spanned
  1438×598px on screen -- three times wider than intended.
- Confirmed via wlogout's own `main.c` that its `GtkGrid` is a plain, unnamed grid
  with no size constraint in the code -- but GTK still expands it to fill the entire
  layer-shell surface (a widget property set at the C level, not something CSS
  `grid { ... }` can override in GTK3).
- Tried `--column-spacing 0 --row-spacing 0` explicitly -- **identical** 1438×598
  measurement, proving the spread isn't about spacing at all; wlogout's grid divides
  the full screen width into N equal columns regardless of button size or spacing
  flags. This is fundamental to how it lays out, not a config mistake.

Given the user's own size reference was wofi's popup, and wofi is already proven in
this exact setup to render at a precise, compact size (verified the app launcher's
600x400 elsewhere) -- switched the whole power menu to a `wofi --dmenu` list instead
of fighting a tool whose layout model doesn't support what was asked:

- New `scripts/.local/bin/power-menu.sh`: prints 5 lines (icon + label) to
  `wofi --dmenu --width 280 --height 260 --style ~/.config/wofi/power-style.css`,
  then runs the matching action from the selection -- same commands already used
  elsewhere in this setup (lock uses the identical
  `swaylock -C ~/.config/sway/lockconfig`).
- New `wofi/.config/wofi/power-style.css`: same visual language as the existing app
  launcher stylesheet, at kitty's 0.85 opacity instead of the launcher's 0.95, so it
  reads as the same "glass" material as the terminal.
- Verified the actual rendered popup by screenshotting it and searching for the Mauve
  border color within the expected center region: **279×259px**, matching the
  requested 280×260 almost exactly.
- Removed the `wlogout` stow package and its `packages/aur.txt` entry entirely --
  abandoned approach, not worth keeping around unused.

## 2026-08-23 (wlogout: fixed a genuinely broken modal, not just restyled it)

User feedback: "the UI of the popup modal is too crud." Investigated with the same
screenshot-and-measure discipline as the caffeine padding fix, rather than guessing at
CSS tweaks -- found real bugs, not just aesthetic ones:

- **The `wlogout` stow package had never actually been `stow`'d.** `~/.config/wlogout/`
  didn't exist at all -- wlogout had been silently falling back to `/etc/wlogout/`'s
  system-default layout and CSS this entire time. Every earlier CSS/layout edit had
  zero effect, because wlogout was never reading any of those files. Caught by running
  it with an explicit `-C`/`-l` path and seeing `Failed to open .../layout` in stderr;
  confirmed by checking `~/.config/wlogout` was simply missing. Now stowed.
- **wlogout's default `--buttons-per-row` isn't 5.** With exactly 5 buttons and no
  explicit `-b`, one button rendered as a proper large card and the other four were
  cramped into a fraction of the row -- confirmed visually via `grim` screenshots
  rendered as ASCII-art brightness maps (no image viewer available in this session).
  Fixed by passing `-b 5` explicitly in the waybar `on-click` command
  (`wlogout -b 5`), which wlogout's own layout math then distributes evenly.
- Tried centering each icon within its card via the `width`/`height` fields
  documented in `wlogout(5)` -- this triggered real `Gtk-CRITICAL` assertion failures
  (`gtk_label_set_yalign/xalign: assertion 'GTK_IS_LABEL (label)' failed`) and only
  marginally improved icon position. Reverted to the default (no `width`/`height`
  override) once confirmed clean and warning-free -- not worth a real GTK error for a
  small positioning tweak.
- Also hit the raw-glyph-gets-silently-stripped issue from earlier sessions many times
  while iterating on this -- inconsistently, sometimes 8+ consecutive identical
  attempts failed before one landed. Every glyph in the final `layout` file was
  written as a `\uXXXX` Python escape and verified by codepoint after writing, not
  trusted on the first attempt.
- Kept the `min-width`/`min-height: 220px` CSS sizing from the first pass as a safety
  net alongside `-b 5`, so card size stays consistent even if buttons-per-row ever
  changes.

Verified the final result with a clean screenshot: 5 evenly-sized floating cards, no
warnings in wlogout's own output.

## 2026-08-23 (power menu: waybar button + wlogout modal)

Added a power button to the far right of the waybar bar (`custom/power`, after
`battery`) that opens `wlogout` — a proper centered floating modal with five large
icon buttons (Lock, Logout, Suspend, Reboot, Shutdown), not a text dmenu list, since
that's what was actually asked for ("very aesthetic... floating... modal").

- New `wlogout` stow package: `layout` (5 buttons, each action wired to what's already
  used elsewhere in this setup -- `swaylock -C ~/.config/sway/lockconfig` for lock,
  matching the manual lock keybind and idle-lock config exactly) and `style.css`
  (Catppuccin Mocha, matching the rest of the desktop: Deep Midnight translucent
  backdrop, floating cards with the same hairline Mauve border as the waybar pills,
  large Nerd Font glyphs standing in for icons instead of bundled image assets --
  consistent with how every other module in this setup does icons).
- Each button gets a distinct hover accent, deliberately breaking from "one consistent
  accent everywhere" (the rule stated for every other waybar module): Mauve for lock,
  Lavender for logout, Teal for suspend, Peach for reboot, Red for shutdown. A power
  menu is the one place where distinguishing "gentle" from "final" by color is real
  feedback, not decoration -- same reasoning already used for workspace hover states.
- Verified every icon glyph (lock, logout, suspend, reboot, shutdown, and the waybar
  trigger's power-off icon) actually exists in JetBrainsMono Nerd Font's charset
  before using it, same discipline as every other icon added this session. Hit the
  raw-character-gets-silently-stripped issue (documented earlier for the tmux
  separators) twice more while building this -- inconsistently this time, sometimes a
  raw pasted glyph survived and sometimes it didn't with no clear pattern -- so
  switched fully to writing `\uXXXX` escapes in Python source and verifying the
  landed codepoints after every single write, rather than trusting either approach
  blindly.
- Added `wlogout` to `packages/aur.txt`. **Not yet installed on this machine** -- AUR
  package installation needs `sudo`, which this session doesn't have:

```bash
yay -S wlogout
```

  The waybar button and config are ready; the button will just do nothing until the
  package above is installed.

## 2026-08-23 (audio/video/brightness robustness audit — found a battery safety gap)

Asked to make sure audio, display, and brightness are all robust and won't
unexpectedly "shut off." Audited each:

- **Brightness was at 1%** (`brightnessctl`: 655/65535) — looked alarming (screen
  effectively looks off) but isn't a bug: `systemd-backlight@backlight:amdgpu_bl1.service`
  is systemd's own brightness persistence (saves on shutdown, restores on boot) working
  exactly as designed. The *previous* session just happened to end at 1%. Bumped it to
  60% for practical use; nothing to fix in config.
- **Audio (pipewire/pipewire-pulse/wireplumber)**: all active, sound plays, volume/mute
  controls work. Clean.
- **Display/GPU**: `dmesg` clean of amdgpu errors or resets, `eDP-1` output active with
  DPMS on. Clean.
- **`batsignal` (battery warnings + forced-suspend-on-danger) was completely broken,
  possibly since it was first configured.** The exec line's comment said "Forces
  Suspend at 5%" but passed `-f` — which is actually batsignal's "battery **full**
  notification" flag (fires when *charging* completes) and requires a percentage
  argument it was never given. Result: `batsignal: Option -f requires an argument.` and
  immediate exit, every single time sway started it. There was no low-battery warning
  and no forced-suspend safety net at all -- a real battery-depletion event would have
  been an uncontrolled power-loss shutdown, not a graceful suspend.

  Fixed with the actual correct flag: `-D COMMAND` ("run COMMAND at the danger level"),
  wired to `-D "systemctl suspend"`. Verified the fix two ways, not just assumed: ran
  the corrected command line directly first (confirmed it starts and finds the battery
  instead of erroring instantly), then after converting to a systemd service, inspected
  `/proc/pid/cmdline` (NUL-separated, unlike `ps`) to confirm systemd's unit-file
  quoting actually kept `"systemctl suspend"` as one argument to `-D` rather than
  splitting it into two.

  Also converted to a systemd service (`systemd/.config/systemd/user/batsignal.service`,
  `Restart=on-failure`) rather than a raw `exec`, matching swayidle and
  sway-audio-idle-inhibit from earlier today -- this is exactly the kind of daemon
  where a silent, unnoticed crash has real consequences (no restart = no warning before
  the battery just dies), so it gets the same auto-recovery treatment.

Added to `install.sh`'s service-enable line.

## 2026-08-23 (verification found two real regressions from this session's own changes)

Went back to check that recent changes actually held up (after the user rebooted to
test the boot-time fix) rather than assuming. `systemctl --failed` was not clean:

- **`swayidle.service` was crash-looping since login**, hitting `start-limit-hit`.
  Root cause: `exec dbus-update-activation-environment --all` -- which imports
  `WAYLAND_DISPLAY`/`SWAYSOCK` into the *systemd --user manager's own environment*
  (separate from sway's process environment, and required before any systemd --user
  service can reach the compositor) -- was sitting near the *bottom* of `sway/config`,
  after `exec systemctl --user restart swayidle.service` had already fired. Introduced
  by me when swayidle got converted to a systemd service a few sessions back; not
  caught at the time because reloading sway to test it doesn't re-run plain `exec`
  lines (only `exec_always` re-fires on reload), so the bug only showed up on a real
  fresh login. Moved the `dbus-update-activation-environment` line to the top of the
  exec block, ahead of anything that depends on it. Fixed the *live* broken state
  separately (ran the import + `systemctl --user reset-failed` + `start` by hand),
  since exec-order fixes in the config file don't retroactively fix an already-running
  session either.
- **`sway-audio-idle-inhibit` had crashed at login and never came back** (segfault in
  `Pulse::connect`, likely connecting to pipewire-pulse before it was fully up) --
  found via `journalctl -p err -b`, not something `systemctl --failed` would show
  since it was a plain `exec`, not a tracked systemd unit, so systemd had no idea it
  died. Converted it to a systemd service too
  (`systemd/.config/systemd/user/sway-audio-idle-inhibit.service`), with
  `After=pipewire-pulse.socket pipewire-pulse.service` to address the likely race and
  `Restart=on-failure` so a future crash recovers on its own instead of silently
  leaving idle-inhibition dead until next login.

Both added to `install.sh`'s service-enable line. Re-checked `systemctl --failed` /
`systemctl --user --failed` clean after applying both fixes, not just assumed.

## 2026-08-23 (boot follow-up: confirmed 4x win, oomd, waybar height fix)

The `iwd`/`systemd-networkd` fix from the previous entry got applied: boot went from
**2min 26s to 36.5s**, confirmed with a fresh `systemd-analyze` run. Went looking for
more, both boot-time and general snappiness:

- Remaining boot-time items (`NetworkManager-wait-online` 5.8s, `docker.service`
  1.7s, `systemd-tpm2-setup{,-early}` ~3.1s combined) are either doing real work
  (actual network readiness, the container runtime) or would need real research before
  touching safely (there's no disk encryption here, so the TPM setup services aren't
  protecting anything critical, but I don't know precisely what else depends on them
  without more digging, and ~3s isn't worth guessing wrong on). Left alone.
- **Enabled `systemd-oomd`** (was disabled). Confirmed the kernel actually supports
  what it needs first (`/proc/pressure/memory` has real PSI data). This is the
  userspace OOM killer that acts *before* a memory-pressure spiral turns into a full
  swap-thrashing freeze — with a browser that can climb into multiple GB of RSS
  against only 4GB of zram swap, this is a real "why did my desktop just freeze for 20
  seconds" prevention, not just a boot-time thing. Added to `install.sh`'s
  service-enable line too.
- **Fixed waybar's height mismatch**: config said `"height": 32`, but every module's
  actual padding (added over this session's redesigns) needs 41px, so waybar was
  silently overriding it and logging a warning on literally every single restart this
  whole session. Just set it to the real value, 41 — no functional change, just an
  honest config that matches what's actually rendered instead of relying on waybar's
  auto-correction and a noisy log.

## 2026-08-23 (found the actual boot-time problem: 2 minutes wasted on a redundant network stack)

Ran a real optimization sweep instead of another cosmetic pass: `zsh -i -c exit` timing
(~200ms after cache warm, fine — p10k's instant prompt is doing its job), `nvim
--startuptime` (~110ms total, fine), `systemd-analyze` and `systemd-analyze blame`.

`systemd-analyze` reported boot as **2min 26s total**, of which
**`systemd-networkd-wait-online.service` alone was 2 minutes** — essentially the
entire boot. Verified this is genuinely dead weight, not something actually needed:

- `nmcli device status` shows NetworkManager owns `wlan0` and is connected.
- `networkctl list` shows `systemd-networkd` *also* trying to configure the same
  `wlan0` (`configuring`, indefinitely — it can never actually finish, since
  NetworkManager already has the interface).
- `/etc/systemd/network/20-{wlan,wwan,ethernet}.network` exist as manual drop-ins —
  leftover from networkd being configured at some point before NetworkManager was
  installed, never cleaned up afterward.
- Separately, `iwd.service` is enabled and running, but NetworkManager's actual wifi
  backend is `wpa_supplicant` (confirmed running, D-Bus-activated by NetworkManager;
  `NetworkManager.conf` has no `wifi.backend=iwd` override) — `iwd` was just a second
  unused wifi daemon sitting in the background the whole time.
- `systemd-resolved` *is* genuinely in use (`resolv.conf` → its stub resolver, real
  DNS answers via `resolvectl status`) — left alone.

**Fixed in the reproducible setup**: `install.sh` was enabling `iwd` alongside
`NetworkManager`, which would have reproduced this exact redundancy (and the 2-minute
boot stall, if a fresh machine's `systemd-networkd` ever got enabled some other way)
on any new machine. Removed `iwd` from the service-enable line — the package stays in
`packages/pacman.txt` since `iwctl` is genuinely useful for bootstrapping Wi-Fi from a
bare TTY before `install.sh` even runs (see the README's Quick Start), it just
shouldn't run as a background service once NetworkManager takes over.

**Not fixed on the live machine** — needs `sudo`, which this session doesn't have:

```bash
sudo systemctl disable --now iwd.service
sudo systemctl disable --now systemd-networkd-wait-online.service systemd-networkd.service
```

Expected result: next boot should land somewhere around 25-30 seconds instead of 2min 26s.

## 2026-08-23 (removed a duplicate wallpaper system, window margins)

### Found and removed a second, untracked, more wasteful wallpaper fetcher

While reloading sway to test an unrelated config change, noticed a real network
fetch happen that had nothing to do with the change. Traced it to
`exec_always --no-startup-id /home/yash/scripts/fetch-bing.sh` in `sway/config` --
a second wallpaper-fetching script, never tracked in this repo, running on
**every sway reload** (not once a day like `wallpaper.timer`). Its own log
(`/tmp/sway_wallpaper.log`) confirmed two runs in the same session just from normal
`swaymsg reload` calls. 50 of the 61 files in `Archive/` turned out to have come
from this script, not the tracked one.

It was actually well-written in places (talked to Bing's real `HPImageArchive` API
directly instead of a third-party proxy, market/index shuffling for variety, archive
pruning) -- but firing on every reload instead of daily directly worked against
"don't add CPU/network load," and it wasn't reproducible since it lived outside the
dotfiles entirely. Its own `fallback.jpg` last-resort file didn't even exist, so its
own fallback path was broken too.

Removed `~/scripts/fetch-bing.sh` and the `exec_always` line entirely. Standardized
on the one already-hardened, tracked, timer-based script
(`fetch_wallpaper.sh`/`wallpaper.timer`, once a day). Ported over the one genuinely
good idea from the removed script -- archive pruning (keep newest 60, prune oldest by
mtime) -- since the tracked script's `Archive/` had no cap and would have grown
unbounded. Verified the prune logic fires correctly with a synthetic over-threshold
test (created 10 dummy files, confirmed the oldest 6 got removed by actual
modification time) before trusting it.

### Window margins + workspace switching feel

- `gaps outer 6` → `9`, and `smart_gaps on` → `smart_gaps inverse_outer`: outer
  (screen-edge) gaps now show specifically when a workspace has exactly one window
  (the common case) so there's always a visible-but-small margin to the screen edge
  then; with multiple tiled windows, outer gaps hide (inner gaps between windows still
  apply) so tiling doesn't waste edge space to a margin you won't see anyway. Plain
  `smart_gaps on` (tried first) hid outer gaps for single-window workspaces too, which
  fought directly against wanting a visible edge margin -- `inverse_outer` reconciles
  both wants instead of picking one.
- `workspace_auto_back_and_forth yes`: pressing the key for the workspace you're
  already on jumps back to whichever workspace you were on before.
- Both are pure sway behavior config -- zero added CPU/RAM, same per-frame gap
  calculation sway already does, just different threshold logic.

True directional slide animation when switching workspaces (the original ask) isn't
achievable on swayfx at any version -- checked the upstream config docs directly
(`animation_duration_ms` only covers individual windows opening/closing, no code path
for animating the workspace switch itself). That would require a compositor built
around it, like Hyprland -- a full compositor swap, not something to start without it
being its own deliberate decision.

## 2026-08-23 (bluetooth fix, caffeine mode)

### Waybar bluetooth module: fixed, same class of bug as before

Root cause of "I don't see bluetooth on the status bar": `format-off` and `format-on`
in the bluetooth module were both **literally empty strings** — same failure mode as
the tmux separators/docker icon a few sessions back (lost glyphs, not a font problem).
Separately, `format-connected` used ``, which is the *speaker* icon
(`nf-fa-volume-down`), not bluetooth — a copy-paste mistake, unrelated to the font
migration. Verified `U+F293` (`nf-fa-bluetooth`) is actually in `JetBrainsMono Nerd
Font`'s charset before using it for all four states; the existing CSS already handles
dimming it when off/disabled and coloring it green when connected, so only the icon
itself needed fixing.

### New: caffeine mode (`custom/caffeine` waybar module)

Added a toggle to keep the screen from dimming/locking/suspending — click the coffee
cup icon in the bar (or run `caffeine-toggle.sh`) to stop it, click again to restore
normal behavior.

Refactored `swayidle` from a raw `exec` line in `sway/config` into a proper systemd
user service (`systemd/.config/systemd/user/swayidle.service`) specifically to support
this cleanly: caffeine-on is just `systemctl --user stop swayidle.service`, caffeine-off
is `systemctl --user start swayidle.service` — no PID tracking, no state file, systemd
already knows whether it's running. `caffeine-status.sh` (polled by waybar every 5s)
reports that same state as the module's icon color (dim gray off, peach glow on).

Deliberately stops swayidle **entirely** rather than using `systemd-inhibit` to just
block suspend: an inhibitor lock wouldn't touch `timeout 600 swaymsg output * dpms
off` at all, since that's swayidle talking to sway directly, never going through
logind. Stopping the whole service is the only thing that keeps the screen itself on
too, which is what "keep it alive" actually means here.

Tried a raw `pkill`/`setsid ... & disown` version first and hit a real, reproducible
hang — the backgrounded `swayidle` process ended up stuck as a direct child of the
toggle script's own bash process (confirmed via `pstree` and `/proc/pid/wchan`
showing `do_wait`), which doesn't happen with well-behaved job control but did happen
here reliably enough to not trust it. The systemd version has no such fragility: no
job-control edge cases, and `Restart=on-failure` for free.

## 2026-08-23 (install.sh end-to-end verification — found a real install-breaking bug)

Went back to close out the one item left unverified: `install.sh` had only ever been
checked piece-by-piece in sandboxes, never proven against the actual current package
manifests. Ran every check that's possible without a spare VM and without `sudo`:

- **Every `packages/pacman.txt` and `packages/aur.txt` entry, checked against the real
  repos** (`pacman -Si` / `yay -Si`, read-only, no root needed). Found a real bug:
  15 packages in `pacman.txt` were actually AUR-only (`brave-bin`, `google-chrome`,
  `swayfx`, `zen-browser-bin`, etc.) — duplicated from `aur.txt`, left over from how
  the manifests were originally generated (`pacman -Qqe` returns *every* explicitly
  installed package regardless of which repo it came from, official or AUR, and that
  got dumped into `pacman.txt` wholesale without subtracting the AUR ones). Separately,
  6 entries in `aur.txt` were `-debug` packages (`bruno-bin-debug`, `swayfx-debug`,
  etc.) — these are auto-generated side effects of building their parent package, not
  real independently-fetchable AUR targets, so `yay -S` would fail trying to fetch them.
  **This mattered because `pacman -S` aborts its entire transaction if even one target
  package name is invalid** — as written, `install.sh` would have failed to install
  *any* of the 104 packages on a truly fresh machine, not just skip the bad ones.
  Removed all 21 bogus entries; every remaining entry in both files now verified to
  resolve.
- **Every external URL the script touches** (9 total: the repo clone, TPM,
  Powerlevel10k, the two zsh plugins, the AUR helper bootstrap, oh-my-zsh's installer,
  Homebrew's installer) — checked with `git ls-remote` for git URLs and a real HTTP
  request for the two raw-file URLs. All resolve.
- **Every systemd service name it enables** (`NetworkManager`, `iwd`, `bluetooth`,
  `docker`, `power-profiles-daemon`, `ufw`, `sddm`, plus the user-level
  `wallpaper.timer`) — confirmed each is a real unit on this system.
- **A full stow simulation with all 13 current packages at once** (the earlier sandbox
  test only used 2 toy packages) against a fake `$HOME` seeded with the actual
  `/etc/skel` files a fresh Arch account would have (`.bashrc`, `.bash_profile`,
  `.bash_logout`) — succeeded cleanly, no false-positive conflicts, every symlink
  (including executable scripts under `.local/bin`) landed correctly.

Still not run as a real, single, uninterrupted execution against an actual blank
machine — that's the one thing that genuinely requires a spare VM or drive. But every
individual piece of it is now verified against reality rather than assumed, and the
one bug that actually would have broken it outright is fixed.

## 2026-08-23 (Docker + UFW writeup, kitty cleanup)

- **`docs/DOCKER_SECURITY.md`** (new): the full explanation of why Docker bypasses UFW
  (it inserts its own `iptables` rules in `DOCKER`/`DOCKER-ISOLATION-STAGE-*`, ahead of
  where UFW's rules apply), exactly what was checked on this machine (`docker ps` —
  nothing running, nothing published, no live exposure), and a concrete fix in two
  layers: bind future publishes to `127.0.0.1` (zero config), or run the new
  `docs/harden-docker.sh` for an actual `DOCKER-USER`-chain-based restriction (allow
  loopback + RFC1918 ranges, drop everything else), with `docs/docker-user-rules.service`
  to make it survive `docker.service` restarts (which reset `DOCKER-USER` to empty).
  Neither script runs automatically anywhere — this couldn't be tested against a real
  container without `sudo`, so it's opt-in with explicit testing steps in the doc
  rather than something applied silently.
- `kitty.conf`: dropped `hide_tab_bar_if_only_one_tab` and `startup_mode` — confirmed
  via `man kitty.conf` that neither exists in kitty 0.48.2 at all (not deprecated
  aliases, just gone). The tab-bar behavior they wanted is kitty's default now
  (`tab_bar_min_tabs 2`); `startup_mode` never mapped to a real directive.

## 2026-08-23 (kitty remote control)

Enabled `allow_remote_control yes` + `listen_on unix:/tmp/kitty-{kitty_pid}` in
`kitty.conf` — `kitty @ ...` / kittens couldn't control the running instance at all
before this (`{"ok": false, "error": "Remote control is disabled"}`), which blocks
live config/font reloads without a full restart. Not force-restarting the running
kitty instance to apply it — this session's remote shell very likely runs *through*
that same kitty window, and killing it would cut the connection. Needs a manual full
quit/reopen of kitty (not just `ctrl+shift+f5`, since `listen_on` sets up a socket at
startup) to actually take effect. Also re-audited the whole live system (not just this
repo) for stray `ZedMono` references post-migration — none found; the font is
consistent across every app that renders it.

## 2026-08-23 (optimization pass)

Went looking for what could be optimized/improved system-wide and fixed what could
safely be fixed without root access (this session's tools have no sudo on this
machine — see the two items at the end that need the user to run them).

### Font: dropped ZedMono Nerd Font entirely

Scoped this as "switch tmux/kitty off the 700MB manual font download" and then found,
partway through, that **ZedMono Nerd Font was actually the primary font across sway,
mako, wofi, zed, and waybar too** — not just kitty/tmux. Deleted the font directory
before catching that (a `grep --include="*.conf" --include="*.sh"` missed the plain
`sway/config`/`mako/config` files with no extension, and the `.css`/`.json` configs
entirely) — a real mistake, caught immediately by re-grepping with no filter, and
since `rm -rf` on ext4 has no undo, the only responsible path forward was finishing
the migration properly everywhere rather than leaving it half-broken.

Switched every reference to `JetBrainsMono Nerd Font` — already a pacman package
(`ttf-jetbrains-mono-nerd`, already in `packages/pacman.txt`), verified via
`fc-query -f '%{charset}'` to cover every codepoint the tmux status bar actually uses
before relying on it. Updated: `kitty.conf`, `sway/config`, `mako/config`,
`wofi/style.css`, `zed/settings.json`, `waybar/style.css`'s font fallback chain, and
removed the now-dead ZedMono download step from `install.sh` entirely — one less
external dependency and one less thing that could fail on a fresh install.

### Committed four "pending WIP" files that turned out to be finished work

These had been sitting uncommitted for a while and were deliberately left alone in
every earlier session on the assumption they might be someone's mid-edit. Actually
reading the diffs this time: all four were complete, coherent work, not unfinished --

- `sway/config`: wires up `swayidle` and `sway-audio-idle-inhibit` automatically at
  startup (previously had to be started manually), plus idle-timeout inhibition for
  fullscreen windows (videos won't get the screen locked mid-playback).
- `waybar/config` + `style.css`: a full redesign -- Nerd Font glyph icons replacing
  emoji throughout, a `network#speed` module added, floating-pill styling reworked
  with real design rationale in the comments (logical module grouping, one consistent
  hover accent instead of per-module colors, tooltips matching the theme).
- `nvim/lazy-lock.json`: routine plugin version bump from normal `nvim` use.

### Display managers: pruned to just the one actually in use

`packages/pacman.txt` had `sddm` (the one actually enabled and running), plus
`greetd` + `greetd-tuigreet` + `ly` installed and unused -- leftovers from earlier
experimentation. Removed the three unused ones from the manifest so a fresh install
doesn't carry them forward. **Not yet removed from this live machine** -- that needs
`sudo`, which this session doesn't have; see the note in `docs/ARCHITECTURE.md`.

### Docker + UFW: documented, not silently "fixed"

Docker manipulates `iptables` directly and can bypass UFW's rules for published
container ports -- a real gap, but checked `docker ps` first and confirmed **no
containers are currently running and no ports are currently published**, so there's
no live exposure today. Given that, and given this session has no `sudo` to test a
firewall change against, writing a specific `iptables`/`ufw` rule I can't verify would
be worse than not touching it -- a wrong firewall rule is a worse outcome than a
correctly-scoped gap. Documented the mechanism and the safe default (bind future
`-p` publishes to `127.0.0.1` explicitly) in `docs/ARCHITECTURE.md` instead.

## 2026-08-13

### Made the wallpaper fetcher bulletproof

Root cause of "sometimes the wallpaper script just crashes sway and I have to keep
reloading": found live in `journalctl --user -u wallpaper.service` — the Bing wallpaper
API occasionally returns a JSON status blob (`[{"success": true}]`) instead of image
bytes. The old script only checked the response was non-empty (`[ -s "$FILEPATH" ]`),
so that JSON got saved as `wallpaper-*.jpg`, symlinked to `current.jpg`, and handed
straight to `swaymsg output * bg ... fill` — which crashes `swaybg` (the process sway
actually delegates background rendering to) since it isn't a real image. The output
goes blank until something reapplies a valid background, which is what "reloading sway
until it works" was actually doing.

Rewrote `scripts/.local/bin/fetch_wallpaper.sh` around three fixes:

- **Actually validate the response is an image** (`file --mime-type`, not just
  non-empty) before it ever touches `current.jpg` or gets near `swaymsg`.
- **Check network connectivity first** (`nmcli networking connectivity check`) and
  give the download itself real timeouts (`--connect-timeout 10 --max-time 20`) and
  3 retries — previously an unreachable network meant an unbounded hang or a fast
  false failure, depending on how DNS/connect behaved that day.
- **Three-tier fallback**, in order: today's freshly-validated download → the last
  known-good wallpaper (`.last_good.jpg`, a stable copy outside the daily
  Active/Archive rotation so it can't itself get archived away or overwritten by a bad
  run) → a plain solid color via `swaybg`'s native `-c`/`solid_color` mode, which needs
  no image file at all and therefore cannot itself fail to parse. A brand-new machine
  with no wallpaper history yet and no network still gets a valid background, never a
  crash.
- Also fixed a latent bug in the *old* script's archiving order: it moved whatever was
  in `Active/` to `Archive/` **before** attempting the new download, so a bad response
  got archived right alongside the real history. Now archiving only happens after the
  new file is confirmed valid.
- Added `flock`-based locking (manual trigger and the daily timer could otherwise race
  each other) and structured logging to `~/.local/state/fetch-wallpaper/fetch-wallpaper.log`
  (simple size-based rotation) — every attempt, failure reason, and fallback decision is
  now visible there instead of the script being a black box between "works" and "crashed
  and I don't know why."

Verified against four scenarios before trusting it live: the real API (happy path), a
fake endpoint returning JSON (the actual historical failure, confirmed it falls back
instead of applying the bad response), an unreachable host (confirmed retry + fallback
to last-known-good), and a from-scratch machine with neither network nor prior
wallpaper history (confirmed the solid-color tier). Then ran it for real on this
machine and confirmed `swaybg` picked up the result correctly.

## 2026-08-13

### Tmux status bar: redesigned and fixed

- **Rebuilt the status bar around a single Catppuccin Mocha palette.** It had drifted
  into a mix of One Dark colors (session/window segments), unrelated Catppuccin accents
  (date/time), and a near-white docker pill (`#E5E9F0`) that clashed with everything
  around it. Now: Mauve (session) / Surface1+Green (windows) / Yellow (docker) / Peach
  (date) / Blue (time) — one dark ink color (`#1e1e2e`) for all pill text.
- **Fixed `bind r`** — it reloaded `~/.tmux.conf`, which hasn't existed since the config
  moved to `~/.config/tmux/tmux.conf`.
- **Fixed the actual glyphs, three times**, because each fix surfaced a new layer of
  the same problem:
  1. Two `.context/*.md` reference docs a redesign was based on turned out to have
     already lost their powerline-separator and docker-icon glyphs — saved as empty
     strings (`@sep_left ""`, `icon=$''`). Copying them verbatim just reproduced the
     loss, not a working config.
  2. Re-typing the glyphs directly into a file-write call *also* silently dropped
     them — something in that write path strips Private-Use-Area Unicode characters.
     Worked around it by writing the codepoints as `\uXXXX` escapes inside a Python
     heredoc run over the shell instead (plain ASCII in transit, decoded to real
     UTF-8 bytes at write time, which does survive).
  3. Once real bytes were landing, the docker icon still rendered as a tofu box —
     wrong codepoint, not a missing font. `U+F395` ("fa-docker") doesn't exist in
     `ZedMonoNerdFont-Regular.ttf`; verified the font's actual glyph coverage with
     `fc-query -f '%{charset}'` before picking a replacement, and switched to
     `U+F308` (`nf-linux-docker`), which the font does contain.
- Added a terminal icon (`U+F489`) in front of the session name — there wasn't one —
  and widened the gap after it once it looked cramped.
- `@continuum-boot` → `off`.

### Made the whole system reproducible from one command

Starting point: a stow-managed dotfiles repo (`~/dotfiles`) covering only
kitty/mako/nvim/sway/tmux/waybar/wofi/zed/zsh, no install script, and several real
(non-symlinked) files quietly living outside the repo entirely.

- **Found and fixed a live secret before it reached GitHub**: `zsh/.zshrc` had
  `GEMINI_API_KEY` hardcoded — uncommitted, but about to go out with the next push.
  Moved it to `~/.zshrc.local` (gitignored, matching the convention the README already
  documented) and had `.zshrc` source that file instead.
- **Vendored everything real-but-untracked**, converting each into a proper stow
  symlink once it was added to the repo:
  - `~/.tmux/scripts/docker_status.sh` → `tmux/.tmux/scripts/`
  - `~/.p10k.zsh` → `zsh/.p10k.zsh`
  - `~/.local/bin/{wf-recorder-toggle,wofi-calc,fetch_wallpaper}.sh` → new `scripts/` package
  - `~/.config/systemd/user/{wallpaper.timer,wallpaper.service,tmux.service}` → new `systemd/` package
  - `~/.config/gtk-{3,4}.0/settings.ini` → new `gtk/` package
  - `~/.config/mimeapps.list` → new `xdg/` package
- **Captured the full package set**: `packages/pacman.txt` (104 official packages) and
  `packages/aur.txt` (22 AUR packages), from `pacman -Qqe` / `pacman -Qqm`.
- **Wrote `install.sh`**, a single idempotent bootstrap script (see
  [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for what it actually does). Bugs
  caught before they shipped — each verified against real command behavior, not
  assumed:
  - `stow -n`'s actual conflict message format didn't match the first draft's parser;
    combined with `set -e -o pipefail` this would have aborted the whole script on the
    very first package, conflicting or not. Verified the real format in an isolated
    `/tmp` sandbox before trusting the parser.
  - `stow */` (both in the script and in the README's own manual instructions) would
    have tried to stow `.git` and `packages/` into `$HOME` — neither is a real
    package. Now built from an explicit, filtered directory listing.
  - `yay`'s stdin syntax for a package list isn't documented/verified the way
    `pacman -S -` is (confirmed straight from `pacman`'s own man page); switched both
    installs to `xargs -a` instead of trusting an unverified assumption about `yay`.
  - `sddm` was going to be `enable --now`'d mid-script, which would hijack the
    console before the rest of the script finished running. Now just `enable`d — it
    takes over on the reboot the script already tells you to do at the end.
  - The `*.local` gitignore rule (for override files like `.zshrc.local`) also matched
    a directory literally named `.local` — which silently swallowed the entire new
    `scripts/.local/bin/` package from `git status` without any error. Tightened the
    glob to `?*.local` (requires a real prefix before `.local`).
- **Theming**: GTK's `settings.ini` sets the theme *name*, but GNOME-aware apps read
  the active theme from dconf. Added `dconf write` calls for `gtk-theme` and
  `color-scheme` to the end of `install.sh` so a fresh install doesn't end up with the
  theme installed but not actually applied.
