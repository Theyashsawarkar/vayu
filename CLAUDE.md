# dotfiles (vayu) -- notes for Claude

Stow-managed: `~/dotfiles/<pkg>/...` is symlinked into `~`. Edit files here
(the symlink targets), never a copy in `~`. Branch/release process:
`docs/VERSIONING.md` (day-to-day work on `development`; every change gets a
dated `CHANGELOG.md` entry). A change with a trade-off, failure mode or
known glitch also gets a symptom-first section in `docs/TROUBLESHOOTING.md`
(on the site as Troubleshooting); see VERSIONING.md.

Commands that need root, or that you can't run yourself (sandbox, permission
rules): use `dvarapala` (github.com/Theyashsawarkar/dvarapala, docs/AI-TOOLS.md),
`"as": "root"` or `"as": "user"`, rather than asking the user to paste them.

`AGENTS.md` holds the same rules for other agents (Codex, Aider...): a
change to a rule here goes there too.

## Secrets: none ever leaves this machine

No key, token, password, keystore, `.env`, private key or private data of
the user's (phone numbers, addresses, real names or messages) goes into any
repo, here or in a tool's. Configs read secrets from outside the repo (the
keyring, `~/.config/<tool>`, the environment); tests, fixtures and
screenshots use made-up data.

- **The guard:** `core.hooksPath` points every repo at the `git` package's
  hooks (`~/.config/git/hooks`, set by `install.sh`). Before each commit and
  each push they run `scripts/.local/bin/secret-scan`: gitleaks, files that
  are secrets by their kind, and the user's private strings in
  `~/.config/git/private-patterns` (on this machine only, 0600; never copy it
  into a repo). Then they run the repo's own `.git/hooks/<name>`. A repo with
  its own `core.hooksPath` (husky) keeps its own hooks instead.
- **On GitHub:** every public repo under Theyashsawarkar has secret
  scanning and push protection on; a new repo gets them when it's created.
- **When the guard stops you:** remove the secret. A false alarm gets a
  `gitleaks:allow` comment or a fingerprint in the repo's `.gitleaksignore`,
  with a line saying why. Never `--no-verify`, never loosen the scan.
- **If one ever got out:** tell the user, revoke or rotate it first, then
  rewrite the history (`git filter-repo --replace-text`) and force-push only
  with their OK; GitHub Support purges what's cached.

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
- **Panels and popups stay on their workspace** (a rule, no exceptions,
  since 2026-12-10): every Vyom panel and every popup or window a tool opens
  (dvarapala, pramana, a tool's own window) is an ordinary window that stays
  on the workspace it opened on and moves like any other (`$mod`+drag, move
  to workspace, `$mod+Shift+<n>`). Never `sticky enable`, never a
  layer-shell surface for something you use (layer surfaces belong to the
  screen and follow you everywhere), never anything that brings it along
  when you switch workspaces: it must never cover the window you went to.
  Only what isn't used, just glanced at, may be a layer surface: the bar,
  notification toasts, the volume/brightness OSD, the wallpaper; and a
  picture-in-picture you chose (drishya mini, nāda's mini player). Vyom's
  ADR 18 has the why; check it in the headless sway (switch workspace,
  move the panel) before calling a panel or popup done.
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
  [`vishvakarma`](https://github.com/Theyashsawarkar/vishvakarma) (skills and
  MCP tools for every AI agent: Vayu's skills, like `dsr`, the Daily Status
  Report, live in its `skills/`, the user's in `~/.config/vishvakarma/skills`;
  `vishvakarma sync`, at login and on kosha install, gives them and Vayu's MCP
  servers to Claude Code (every vesha profile), Codex, opencode and Gemini
  CLI). A new skill or agent-facing MCP tool goes into vishvakarma, never into
  one agent's config by hand.
  [`pattan`](https://github.com/Theyashsawarkar/pattan) (dev servers'
  ports, Docker's and their tunnels: a Go command, the prefix P popup and
  the dev-servers capsule's click) and
  [`nauka`](https://github.com/Theyashsawarkar/nauka) (Docker: a Go
  command, the prefix D popup and the Docker capsule's click); both
  plugins build `bin/<name>` on first use when it isn't on PATH.
  [`sutradhar`](https://github.com/Theyashsawarkar/sutradhar) (any agent in
  your real browser: Chrome, Firefox, Zen; it also posts to X and LinkedIn;
  payments, passwords and OTPs are handed to you).
  [`nada`](https://github.com/Theyashsawarkar/nada), the music player, and
  [`dvarapala`](https://github.com/Theyashsawarkar/dvarapala), root commands for
  AI agents (both cloned into `~/.local/share/<name>` by `install.sh`).
  [`vesha`](https://github.com/Theyashsawarkar/vesha), Claude Code
  accounts (kosha package; tmux `prefix C` popup; its `claude` wrapper in
  `~/.local/bin` and `vesha.service` watcher come from `vesha install-shim`
  and `vesha service install`).
  [`varna`](https://github.com/Theyashsawarkar/varna), the theme engine,
  and [`vinyasa`](https://github.com/Theyashsawarkar/vinyasa), the settings
  app on top of it (`Super+,`); both kosha packages. See "Colours" below.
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

## Colours: everything follows the theme (varna)

The desktop's colours come from one theme, applied by
[varna](https://github.com/Theyashsawarkar/varna) (`varna apply <theme>`,
or vinyasa's Theme page). Each tool's config includes one file varna writes
(`~/.local/state/varna/<tool>`, waybar's `varna.css` next to its style),
listed by `varna tools`; `varna doctor` must pass.

- **Never hardcode a colour** in a config here. Use the tool's theme names:
  waybar `@accent`, `@base`, `alpha(@red, 0.4)` (style.css) and `{{accent}}`
  in `config.varna` (the real `config` is generated, gitignored); tmux
  `#{@accent}`, `#{@accent2}`, `#{@ink}`, `#{@fg}`... in formats; fzf
  `$VARNA_FZF_COLORS` in scripts; Vyom `@accent`, `@base`... A fixed value is
  allowed only as the fallback *before* the include (it's what shows without
  varna).
- **A colour a theme doesn't have** (a new role, a tool-specific shade) goes
  into varna: a role or a `[tools.<tool>]` extra in the theme, read with a
  fallback (`{{name|overlay1}}`). Change varna in its repo, release, `kosha update`.
- **A new tool** that has colours gets a template in varna (README "Adding a
  tool") and its include line here.
- waybar and mako won't start without their included file:
  `vayu-theme-ensure` (sway runs it before them, install.sh too) writes it.
- Test theme changes with a throwaway HOME (`HOME=$(mktemp -d) varna apply
  nord`); varna never reloads the live desktop from there. Don't switch the
  user's theme unless asked.

## Keybindings: one registry, always in sync

`scripts/.local/bin/keybind-search.py` is THE place to find any keybinding
on this system except Neovim (which has its own keymap search). It reads
every source live and backs two searches:

- **Super+Shift+/** (sway) -- every source, in wofi.
- **prefix ?** (tmux) -- tmux keys in an fzf popup; Enter runs the binding.

So whenever you **create, change, or delete a keybinding anywhere**, in the
same change:

1. Write the description as **`<Verb> <object> (details)`**: "Kill current
   window", "Open lazygit popup (current directory)", "Raise volume 5%",
   never "Lazygit popup" or "Volume up". Both searches match in typed
   order, and their placeholder tells the user to search action + object
   ("kill window"), so a noun-first description is unfindable that way.
   `--check` rejects a first word that isn't in `VERBS` in the script. Add a
   verb there only if no existing one fits. Put the specifics in the
   parentheses and keep the object word people would type (window, pane,
   session, volume, screenshot...).

2. Describe it with that source's annotation (the search only shows what is
   annotated, and `--check` fails otherwise):

   | Source | Where | How to describe it |
   |---|---|---|
   | Sway | `sway/.config/sway/config` | `#: Description` line directly above the `bindsym` (applies to the consecutive run of bindsyms below it; `{}` = last word of each command, e.g. `#: Switch to workspace {}`) |
   | Tmux | `tmux/.config/tmux/tmux.conf` | `bind -N "Description" ...` (plugin keys without -N: add to `TMUX_PLUGIN_NOTES` in the script) |
   | Kitty | `kitty/.config/kitty/kitty.conf` | `#: Description` line directly above the `map` |
   | Zed | `zed/.config/zed/keymap.json` | trailing `// Description` (else the action name is shown) |
   | nāda (music player, own repo) | `nada/*.py` in github.com/Theyashsawarkar/nada (scanned at `~/.local/share/nada/nada`) | `# keybind: Nada/<scope> \| <keys> \| <description>` |
   | vesha (Claude Code accounts, own repo) | `vesha/tui.py` in github.com/Theyashsawarkar/vesha (scanned at `~/.local/share/vesha/vesha`) | `# keybind: Vesha/switcher \| <keys> \| <description>` |
   | vinyasa (settings app, own repo) | `vinyasa/app.py` in github.com/Theyashsawarkar/vinyasa (scanned at `~/.local/share/vinyasa/vinyasa`) | `# keybind: Vinyasa/settings \| <keys> \| <description>` |
   | Keys inside a script/popup (fzf `--bind`, pickers) | the script, in `~/.tmux/scripts`, `~/.local/bin`, `~/.config/sway/scripts` or a tmux plugin's `scripts/` or `bin/` (`~/.tmux/plugins/*/{scripts,bin}`) | `# keybind: <Source>/<scope> \| <keys> \| <description>`, e.g. `# keybind: Tmux/session picker \| Ctrl+x \| Kill the highlighted session` |
| Kernel Magic SysRq | `system/etc/sysctl.d/99-sysrq.conf` (scanned at `/etc/sysctl.d`, so run `system/apply.sh` first) | `# keybind: Kernel \| <keys> \| <description>` |
| dvarapala approval window (own repo) | `lib/dialog.py` in github.com/Theyashsawarkar/dvarapala (scanned at `/usr/local/lib/dvarapala`, installed by its `install.sh`) | `# keybind: Dvarapala/root approval \| <keys> \| <description>` in its docstring |

   **Tools follow the Space grammar** (docs/KEYBINDINGS.md, "The Space
   grammar"): Normal/Insert modes, Space as the leader, the reserved leader
   groups meaning the same in every tool. Say a key's mode after its scope
   (`# keybind: Vyom/ganit calculator:normal | Space y y | Copy the answer`)
   and name each leader group (`# keybind-group: Vyom/ganit | Space y | Copy`).
   `--check` warns when a key breaks the grammar; `--check --strict` fails.

   A new tool with its own keybinding config gets a parser in
   `keybind-search.py` (and a row here) rather than going unlisted.

3. Reload what you changed (`tmux source-file ~/.config/tmux/tmux.conf`,
   `swaymsg reload`), then run:

   ```
   ~/.local/bin/keybind-search.py --check          # must print OK
   ~/.local/bin/keybind-search.py --list <source>  # eyeball the entry
   ```

   `--check` also catches a key bound twice in the same sway/kitty scope.
   It needs a running tmux server to check tmux (it says so if not).

4. Update `docs/KEYBINDINGS.md` if it lists that area.

A Claude Code hook (PostToolUse on Edit/Write, `keybind-check-hook.sh`)
runs `--check` automatically after edits to these files and reports any
failure back -- fix it, don't ignore it. Every Claude Code hook of Vayu's
(this one and claude-tmux's) is declared in the vishvakarma fragment
`claude/.local/share/vishvakarma.d/dotfiles.toml`, and `vishvakarma sync`
(run by `install.sh`) puts it in `~/.claude/settings.json`: vishvakarma is
the one writer of that file, which Claude Code also rewrites itself. A new
hook goes in the fragment, never into settings.json by hand. The global
`~/.claude/CLAUDE.md` is the stowed `claude/` package.
Edits made through Bash/sed don't trigger the hook: run `--check` yourself.

## tmux specifics worth knowing

- Popups (`display-popup`) must never run a command that attaches a tmux
  client: a client started inside a popup attaches *to the popup*. Collect
  input in the popup, act after it closes (see `cmd_prompt.sh`,
  `tmux_keys.sh`), and pin tmux calls to the invoking client with `-c`.
- tmux.conf is re-sourced on every `prefix r` and on attach: never use
  `set -a`/`-as` on options (they grow on every reload); use fixed array
  slots like `terminal-features[90]`.
- No status-line messages: notify via `notify-send -a tmux` (mako) instead.
- Test on an isolated server, never the live one:
  `tmux -L outer -f /dev/null new -d -s o -x 160 -y 45 "env -u TMUX tmux -L inner -f ~/.config/tmux/tmux.conf new -A -s main"`
  and drive it with `tmux -L outer send-keys -t o ...`. Point resurrect at
  a scratch dir first (`tmux -L inner set -g @resurrect-dir ...`).
