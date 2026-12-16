# Global notes

- System config lives in `~/dotfiles` (stow-managed, see its `CLAUDE.md`).
  Read `~/dotfiles/CLAUDE.md` before changing anything there.
- **Keybindings:** whenever you create, change, or delete a keybinding
  anywhere on this system (sway, tmux, kitty, zed, nāda, or keys inside a
  script/popup) -- everything except Neovim -- it must show up correctly
  in the central keybinding search (`Super+Shift+/`, and `prefix ?` for
  tmux). Describe it verb-first, `<Verb> <object> (details)` like "Kill
  current window" (users search action + object). Annotate it as
  `~/dotfiles/CLAUDE.md` describes, then run
  `~/.local/bin/keybind-search.py --check` and make it pass.
- **No secrets ever reach GitHub, or any git remote** (a rule, no exceptions):
  no keys, tokens, passwords, keystores, `.env` files, private keys, and none
  of the user's private data (phone numbers, addresses, real people's names or
  messages in tests, fixtures or screenshots: use made-up ones). Keys live
  outside repos (`~/.config/<tool>`, the keyring) and code reads them from
  there or the environment. Every commit and push here goes through
  `secret-scan` (gitleaks, secret-type files, the user's private strings in
  `~/.config/git/private-patterns`): when it stops one, remove the secret;
  never `--no-verify`, never weaken the scan, never put a private string in a
  repo to allow it. If a secret did go out: tell the user at once, rotate
  it, then rewrite history only with their OK.
- **Commands you can't run yourself** (need root, or blocked by your
  sandbox or a permission rule): don't ask the user to copy-paste them.
  Send them to `dvarapala` (JSON on stdin: `requester`, `reason`,
  `commands: [{cmd, why, as, cwd}]`; `dvarapala --help` / `--schema`).
  `"as": "root"` (default) runs as root via `bash -c` from `/` and needs
  the user's password; `"as": "user"` runs as the user in `cwd` (absolute,
  default home), outside your sandbox, approved with a click. The user sees
  each command with its `why`, marked ROOT or YOU, and ticks what to allow;
  you get JSON back with each command's `state`
  (ok/failed/skipped/declined/not_run), exit code and output. No stdin:
  use non-interactive flags (`pacman --noconfirm`). User commands get a
  filtered session environment, not yours: pass what they need on the
  command line. Respect declined commands; never retry a denied request
  unasked, and never use it to get around a refusal. If `dvarapala` is
  missing, fall back to giving the commands as before.
- **Secrets you need (an API token, a password)**: never ask the user to
  paste one into the chat (it lands in the conversation's log), and never
  ask them to run `read -s` (a `!` command has no keyboard). Ask dvarapala
  with `"secrets": [{path, what, why}]` (alone or with commands): the user
  types it into its window, it's saved to that file (0600, in their home,
  never in a repo) before your commands run, and you only learn whether it
  was saved. Read it from the file.
- **Opening things in a browser** (links, URLs, HTML files you made): use
  `xdg-open <url-or-file>`, which opens the system's default browser,
  whatever it is. Never launch a specific browser (`google-chrome`,
  `zen-browser`, `firefox`…) and never assume which one is the default.
- **Every tool we make has a logo and a Sanskrit shloka**: a Sanskrit name,
  `assets/logo.svg` in the family's style, and one real, verified verse as
  its tag, in its README, on its website and on its own screen where there's
  room. Never write or adapt a verse. The `tool-identity` skill has the
  details (vishvakarma gives it to every agent).
- **Our tools' screens and websites look Spatial** (Vayu's design): graphite
  glass that floats, very round, where you are shown by brighter glass or a
  near-white pill, no glows; colour only where it means something (red danger,
  green done, yellow waiting, peach what to look for), and forms that open
  read-only, so stray typing changes nothing. The `tool-identity` skill has the
  details.
- **Every corner is rounded, in every tool** (a rule): frames, cards, bubbles, popups,
  buttons, progress bars and website boxes. In a terminal use `╭╮╰╯`, even beside
  heavy lines (`━┃`): Unicode has no heavy arc, and `┌┐└┘` or `┏┓┗┛` are never used.
  In CSS, a visible corner never has `border-radius: 0`. The only exceptions are
  what can't be rounded: fullscreen windows, and tmux's own pane borders.
- **A caret only where you can type** (a rule, every site, web app, app and
  recording we make): the blinking text caret appears only in a real input
  field (input, textarea, select, contenteditable). Everything else is
  read-only and never shows one, even with caret browsing (F7) on or after a
  click: headlines, verses, tags, buttons, nav, cards. On the web:
  `html{caret-color:transparent}` and `caret-color:auto` back on the fields;
  interface parts `user-select:none` with the arrow (or the hand on what's
  clickable), the I-beam only over text meant to be read and copied. In
  screenshots and demo videos too: a read-only terminal or editor shows no
  cursor (in Neovim `hi Cursor blend=100`, `set nocursorline`).
- **Every mobile app is true dark, with a light mode** (a rule, every app we
  make for the phone): dark is the default and is *true* dark: the page is pure
  black `#000000` (an OLED turns those pixels off), panels and cards rise from
  it in the app's own dark shades, no grey or tinted "near-black" page. Light
  mode follows the phone's setting and is soft, never glaring white: a warm
  off-white page (parchment, not `#fff`), panels a step brighter, dark ink text,
  the meaning colours deepened to keep 4.5:1. Both come from one palette per
  mode (no colour hard-coded for one mode); the splash, status bar and Android
  window match the mode; a terminal or a picture-like tile may stay dark. Check
  both modes on a device or emulator before calling it done.
- **Every list or search page gets search + sort** (a rule, every project: mobile,
  web, admin panels, and the API behind them): a search bar that is case-insensitive
  (several words in any order; a clear button; an empty state naming the search),
  searching the fields agreed for that page (ask when unsure; by default the item's
  name and its owner's name, e.g. campaign + brand name), sorting with the
  usual options (newest, oldest, name A–Z / Z–A, plus what fits the data, current
  sort visible, stable tie-break), and filters that combine with both. Search and
  sort on the server when the list is paginated; client-side only when the whole
  list is loaded. Test search, sort and their combination.
