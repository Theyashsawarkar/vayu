# dotfiles (vayu) -- notes for AI agents

For any agent working in this repo (Codex, Aider, Claude Code...).
`CLAUDE.md` has the full notes and applies to every agent, not only
Claude: read it before changing anything. The rules that matter most are
repeated here; when a rule changes, change it in both files.

- Stow-managed: `~/dotfiles/<pkg>/...` is symlinked into `~`. Edit files
  here, never a copy in `~`.
- Day-to-day work on `development`; every change gets a dated
  `CHANGELOG.md` entry (`docs/VERSIONING.md`).
- No secrets in any repo, ever: keys, tokens, passwords, keystores, `.env`,
  private keys, or the user's private data (use made-up data in tests and
  screenshots). Every commit and push runs `secret-scan` (CLAUDE.md
  "Secrets"); when it stops one, remove the secret. Never `--no-verify`.
- Commands that need root, or that you can't run yourself (sandbox,
  permission rules), go through `dvarapala` (github.com/Theyashsawarkar/dvarapala,
  docs/AI-TOOLS.md), `"as": "root"` or `"as": "user"`, never pasted commands.
- Any keybinding created, changed or removed must show up in the central
  keybinding search: describe it verb-first and annotate it as CLAUDE.md
  "Keybindings" says, then make `~/.local/bin/keybind-search.py --check`
  pass. Tools follow the Space grammar (docs/KEYBINDINGS.md): Normal/Insert
  modes, Space as the leader, reserved leader groups; annotate a key's mode
  (`<Source>/<scope>:normal`) and each group (`# keybind-group:`).

## Hardware: detect it, never assume it

Vayu runs on more than the laptop it was built on (different CPUs, GPUs,
Wi-Fi cards, batteries, screens). Anything hardware-related is detected at
runtime or install time, with a clear message when the hardware can't do
it: device names (`wlan0`, `BAT0`, `eDP-1`) are looked up, not written in;
capabilities are checked before use (e.g. vayu-hotspot asks NetworkManager
whether the Wi-Fi card can be an access point and has 5 GHz); packages
that depend on the CPU or GPU come from `packages/hardware.sh`. A feature
the hardware can't support says so and how to get around it, instead of
failing silently. Known limits go in `docs/TROUBLESHOOTING.md`
("Hardware: a different laptop...").

## Logs and services: the journal, one unit per long-running piece

- Diagnostics go to stderr, never a tool's own log file; the launcher routes
  it: a user unit's stderr is the journal; a script run by tmux (`run -b`
  drops stderr) or waybar starts with the `logger -t` line the others have
  (see `claude-tmux`). Python: `logging`, `log.exception` where you catch.
  Read it all with `vayu-logs [tool]`.
- Anything that runs for the whole session is a systemd user unit
  (`PartOf=graphical-session.target`, `Restart=` with `RestartSteps=5`,
  `RestartMaxDelaySec=60`, `StartLimitIntervalSec=0`), started from the
  `UNITS` list in `sway-session.sh`, never an `exec` in sway's config (that
  races the environment import). A `*.service.d` drop-in folder goes in
  `STOW_REAL_DIRS` (systemd ignores a symlinked one).
- **Everything follows the Spatial look** (a rule, since 2026-11-25): every
  popup, panel, window and website looks like Vyom's: graphite glass at
  varna's `ui.glass` with a lit top edge, very round (28 px panels, pills for
  controls), where you are shown by brighter glass or a near-white pill
  (never a coloured bar), colour only for meaning, no glows, a mode pill, key
  caps in the footer, the theme's colours only (docs/ARCHITECTURE.md, "One look").
- **Every corner is rounded, in every tool** (a rule): frames, cards, bubbles, popups,
  buttons, progress bars and website boxes. In a terminal use `╭╮╰╯`, even beside
  heavy lines (`━┃`): Unicode has no heavy arc, and `┌┐└┘` or `┏┓┗┛` are never used.
  In CSS, a visible corner never has `border-radius: 0`. The only exceptions are
  what can't be rounded: fullscreen windows, and tmux's own pane borders.
- Test GUI changes in a headless sway with its own D-Bus session
  (`dbus-run-session`, `WLR_BACKENDS=headless`, grim, `wtype -s 250`),
  never by restarting or driving the user's running desktop.

## Plugins: every plugin in its own repository

Every plugin we create for any tool (tmux, Neovim, zsh, waybar, Vyom...)
lives in its **own repository** under github.com/Theyashsawarkar, and vayu
**pulls it in** through that tool's plugin mechanism. Plugin source is never
copied into this repo. That way each plugin is independent: it is tested,
versioned and upgraded on its own, and people can install just the plugins
they want without the rest of vayu.

- **Where:** develop it in `~/personal/<name>` (the personal git identity
  applies there; see the global notes) and push it to
  `github.com/Theyashsawarkar/<name>`, public. Name it after the tool's
  convention: `tmux-<name>`, `<name>.nvim`, `zsh-<name>`...
- **How vayu includes it:** the tool's own plugin manager, so `install.sh`
  and updates handle it: tmux `set -g @plugin 'Theyashsawarkar/<name>'` in
  tmux.conf (TPM; `install.sh` clones every `@plugin` line, and
  `plugins-missing.sh` clones new ones on the next tmux load), Neovim a
  lazy.nvim spec, and so on. A tool with no plugin manager gets a
  `clone_if_missing` in `install.sh`.
- **Standalone first:** the plugin must work on a stock setup without vayu:
  sane defaults, no hardcoded vayu paths or `/home/yash`, a README with
  install steps for that tool alone and every option. Vayu's look and
  behaviour go through the plugin's options, set in vayu's config (e.g.
  sangam's `@sangam-launcher` points at vayu's `popup.sh`).
- **A tool first, when it can be one:** if what we build is useful
  outside its host (sangam is a PR tool, not only a tmux popup), make it a
  command anyone can install and run on its own (an installer, `make
  install`, a package, `--help`, a `doctor` check), with the host
  integration as one way to use it. The plugin manager's copy can then be
  linked onto PATH by `install.sh`.
- **Keybindings still show up in the search:** keys a plugin binds use
  `bind -N "<Verb> <object> (details)"` (or a `TMUX_PLUGIN_NOTES` entry),
  and keys inside its scripts keep their `# keybind:` lines: tmux plugins'
  `scripts/` and `bin/` dirs (`~/.tmux/plugins/*/{scripts,bin}`) are
  scanned. Run
  `keybind-search.py --check` after installing it, as for any key change.
- **Changes:** fix or extend a plugin in its repo, with its own CHANGELOG
  and tags; vayu's CHANGELOG notes only what changes for vayu (a plugin
  added or removed, options changed). To test a local plugin change inside
  vayu, temporarily symlink `~/.tmux/plugins/<name>` to `~/personal/<name>`
  and put the real clone back after pushing (`prefix U` updates).
- **Installed by kosha:** every tool repo is a package of
  [`kosha`](https://github.com/Theyashsawarkar/kosha), Vayu's package manager:
  a new tool gets a table in kosha's `registry.toml` (repo, kind, requires,
  commands) and a line in `KOSHA_PACKAGES` (packages/manifest.sh), and needs
  release tags and a CHANGELOG with `## vX.Y.Z` sections. `kosha update`
  moves installs between releases; to test a local change, `kosha link
  <name> ~/personal/<name>` and `kosha unlink <name>` afterwards.
- **Existing:** [`sangam`](https://github.com/Theyashsawarkar/sangam)
  (pull requests: a command, the prefix G popup, and `sangam mcp` for
  agents; `install.sh` links TPM's copy to `~/.local/bin/sangam`).
  [`narada`](https://github.com/Theyashsawarkar/narada) (Gmail and
  Google Chat: a Go command, the prefix e popup, and `narada mcp` for
  agents; its plugin builds `bin/narada` on first use when it isn't on
  PATH).
  [`pattan`](https://github.com/Theyashsawarkar/pattan) (dev servers'
  ports, Docker's and their tunnels: a Go command, the prefix P popup and
  the dev-servers capsule's click) and
  [`nauka`](https://github.com/Theyashsawarkar/nauka) (Docker: a Go
  command, the prefix D popup and the Docker capsule's click); both
  plugins build `bin/<name>` on first use when it isn't on PATH.
  [`sutradhar`](https://github.com/Theyashsawarkar/sutradhar) (any agent in
  your real browser: Chrome, Firefox, Zen; it also posts to X and LinkedIn;
  payments, passwords and OTPs are handed to you).
  [`vishvakarma`](https://github.com/Theyashsawarkar/vishvakarma) (skills and
  MCP tools for every AI agent: Vayu's skills, like `dsr`, the Daily Status
  Report, live in its `skills/`, the user's in `~/.config/vishvakarma/skills`;
  `vishvakarma sync`, at login and on kosha install, gives them and Vayu's MCP
  servers to Claude Code (every vesha profile), Codex, opencode and Gemini
  CLI). A new skill or agent-facing MCP tool goes into vishvakarma, never into
  one agent's config by hand.
  [`vyom`](https://github.com/Theyashsawarkar/vyom), the launcher/panels
  runtime that replaced wofi and nwg-bar, and its tools, each its own
  repo: dvara (apps), ganit (calculator), smriti (clipboard), bhava (emoji),
  tarang (Wi-Fi + hotspot), setu (Bluetooth), patra (Docker),
  akashvani (notifications), mudra (keybindings), urja
  (battery), vishram (power menu), kendra (quick settings), dhanvantari
  (health: crash loops, every tool's errors, disk/Docker/cache/memory waste;
  fixes only after you approve them in dvarapala). `install.sh`
  clones Vyom to `~/.local/share/vyom/core` and the tools
  (`VYOM_TOOLS`, packages/manifest.sh) to `.../plugins/`; Vayu's settings
  for them are the `vyom/` stow package. A script that needs a picker uses
  `vyom dmenu -p PROMPT` (stdin choices, stdout pick), never a new wofi.
