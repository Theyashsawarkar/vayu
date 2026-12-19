# Global notes

Rules that hold in every session. Each names the skill or file with the
detail: load it when the rule applies. The agent setup itself (skills,
plugins, MCP servers, hooks, packs per project) is vishvakarma's: change it
in `~/.config/vishvakarma/stack.toml` (private repo) or a fragment, then
`vishvakarma sync`; never edit `~/.claude/settings.json` or skill folders by hand.

## System

- System config lives in `~/dotfiles` (stow-managed): read its `CLAUDE.md`
  before changing anything there.
- **Keybindings** (anything except Neovim): every key you add, change or
  remove must show up in the keybinding search. Describe it verb-first
  (`Kill current window`), annotate it as `~/dotfiles/CLAUDE.md` says, and
  make `~/.local/bin/keybind-search.py --check` pass.
- **No secrets ever reach any git remote** (no exceptions): no keys, tokens,
  passwords, keystores, `.env`, private keys, or the user's private data
  (real phone numbers, addresses, names or messages in tests, fixtures or
  screenshots: use made-up ones). Keys live outside repos. `secret-scan` runs
  on every commit and push: when it stops one, remove the secret; never
  `--no-verify`, never weaken it. If one went out: tell the user at once,
  rotate it, rewrite history only with their OK.
- **Commands you can't run** (root, sandbox, permission rule) and **secrets
  you need**: through dvarapala (the `dvarapala` skill), never copy-paste or
  a secret in the chat. Respect declined commands.
- **AWS: two accounts, always name one.** `--profile personal` for
  `~/personal` and `~/dotfiles`, `--profile work` for everything else (your
  `AWS_PROFILE` may be stale). `aws sts get-caller-identity --profile <p>`
  before anything that changes state; an expired token: `aws sso login
  --profile <p>`. Never create IAM users or access keys to get around a login.
- **Opening a link or file you made:** `xdg-open`, never a named browser.

## What we build

- **Every tool we make has a Sanskrit name, a logo and a real, verified
  shloka** (never written or adapted): the `tool-identity` skill.
- **Design work goes through `shilpa`** (every site, app, dashboard,
  component, illustration): it picks the lane and the plugin, gates the
  result, and holds the house rules in full (`references/house-rules.md`).
  In one line each:
  - our tools and sites are **Spatial** (graphite glass, near-white where you
    are, colour only for meaning, forms open read-only);
  - **navigation follows the portfolio** (`~/personal/portfolio`): a bottom
    dock with its gliding lens on websites, the left pane on dashboards; copy
    its CSS and `glide()`;
  - **every corner is rounded** (terminals `╭╮╰╯`, never `border-radius: 0`);
  - **a caret only where you can type**, in recordings too;
  - **phone apps are true dark** (`#000`) with a soft light mode;
  - **every list gets search + sort** (server-side when paginated);
  - **ten interaction rules on every screen:** the main button in the same
    spot, labels above inputs, errors that explain the fix, scroll position
    kept, progress shown, unmistakable selected states, destructive actions
    apart, empty states that teach, disabled buttons that say why, readable
    line length (≈65ch);
  - open creative choices go through `antialgorithm`.
- **Fast, and proven fast:** the `vega` skill for every launch and every
  "it's slow": baseline first, one change at a time, before → after.
- **Six legal risks before a launch** with signups, analytics, marketing
  email, subscriptions or uploads: the `vidhi` skill (not legal advice; facts
  and legal text come from the user).

## Telling the story

- **Wins go to Kīrti** (every session, every project): when you finish
  something worth telling, hand it over with the `kirti` skill before you end
  the task. Real numbers only. Never post or draft posts yourself; the user
  only vetoes. Titles, hooks and covers anywhere: the `akarshan` skill.
