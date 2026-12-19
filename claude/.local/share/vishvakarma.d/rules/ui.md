---
paths:
  - "**/*.{tsx,jsx,ts,js,mjs,vue,svelte,astro,html,htm,css,scss,sass,less}"
  - "**/*.{ejs,hbs,njk,liquid,mjml}"
  - "**/app.json"
  - "**/DESIGN.md"
---

# House UI rules (loaded when you touch UI files)

Design work goes through the `shilpa` skill; its `references/house-rules.md`
has every rule in full. In one line each:

- Our tools and sites are **Spatial**: graphite glass, near-white where you
  are, colour only for meaning, forms open read-only.
- **Navigation follows the portfolio** (`~/personal/portfolio`): a bottom dock
  with its gliding lens on websites, the left pane on dashboards; copy its CSS
  and `glide()`.
- **Every corner is rounded** (terminals `╭╮╰╯`, never `border-radius: 0`).
- **A caret only where you can type**, in recordings too.
- **Phone apps are true dark** (`#000`) with a soft light mode.
- **Every list gets search + sort** (server-side when paginated).
- **Ten interaction rules on every screen:** the main button in the same
  spot, labels above inputs, errors that explain the fix, scroll position
  kept, progress shown, unmistakable selected states, destructive actions
  apart, empty states that teach, disabled buttons that say why, readable
  line length (≈65ch).
- Open creative choices go through `antialgorithm`.
