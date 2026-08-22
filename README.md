# Nixndme

A dark, frosted-glass [Omarchy](https://omarchy.org/) theme, née "Wetware."
Neutral graphite base (`#08090a`) with a phosphor-green primary signal
(`#4ade80`) and a violet secondary (`#b79cfb`) — built for tiling a dozen
panes at 2am and thinking in graphs. Colder and more synthetic than a
typical blue-charcoal theme; more "neural net" than "cozy."

Drives the compositor blur/opacity, the bar/lock/menu surfaces, and every
templated app Omarchy themes (terminal, btop, neovim, vscode, etc.) from a
single `colors.toml`. Every text/border contrast pair was checked against
WCAG AA before shipping — dim text sits at 5.7:1, the inactive window
border blends to ~2.3:1 against the background, both picked to stay legible
even with several tiled panes open and dimmed at once.

## Install

```sh
omarchy theme install https://github.com/NixndME/Nixndme.git
```

This clones straight into `~/.config/omarchy/themes/nixndme` and applies it.

## Reapply after editing

```sh
omarchy theme refresh   # regenerate all templated app configs
omarchy theme set nixndme
```

## Contents

- `colors.toml` — the palette every other config derives from
- `shell.toml` — bar, lock screen, launcher, popups, notifications
- `icons.theme` — `Yaru-dark`
- `backgrounds/` — 3 dark abstracts, all hand-built to match the palette:
  - `synapse-web` — a neural/node-link graph, interest kept to the corners
    so it doesn't fight tiled windows for attention
  - `void-grid` — near-solid black with a faint grid and a single cursor
    glyph, for when even the graph is too much
  - `synapse-glass` (default) — broad overlapping green/violet/cyan glow
    fields spread across the frame, built specifically to give the
    compositor blur something to diffuse into a visible frosted-glass look
- `hypr/looknfeel.lua` — window-manager feel (gaps, rounding, blur,
  inactive-window dim, focus border/rounding highlight — no glow, tried
  twice and rejected both times as too spread-out).
- `hypr/bindings.lua` — personal keybinding overrides. Currently: `SUPER+A`
  select-all, injected as a real Ctrl+A into the focused window (same
  technique Omarchy's own SUPER+C/V/X universal clipboard bindings use),
  skipped inside terminals on purpose since Ctrl+A there is shell
  line-editing / the tmux prefix, not select-all. Also carries a few
  machine-specific `hl.unbind` calls from this install's debloat setup —
  worth a skim before reusing verbatim elsewhere.

  Neither `hypr/*` file is pulled in by `omarchy theme install` — that
  command only clones the theme files above. To restore these on a fresh
  machine, copy them in manually:

  ```sh
  cp hypr/looknfeel.lua hypr/bindings.lua ~/.config/hypr/
  hyprctl reload
  ```

- `zen/` — matching theme for the Zen browser chrome (toolbar, tabs, URL
  bar, popups, sidebar) plus a content-side stylesheet scoped to
  privileged/blank pages only, so real websites are never touched. Also
  **not** pulled in by `omarchy theme install`. To restore on a fresh
  machine, copy into your Zen profile's `chrome/` folder (find the profile
  dir with `ls ~/.config/zen/`) and enable the one required pref:

  ```sh
  PROFILE=~/.config/zen/<your-profile-dir>
  mkdir -p "$PROFILE/chrome"
  cp zen/userChrome.css zen/userContent.css "$PROFILE/chrome/"
  cp zen/user.js "$PROFILE/user.js"
  # then restart Zen
  ```

- `branding/screensaver.txt` — the idle-timeout screensaver text, replacing
  Omarchy's stock "OMARCHY" wordmark with "NIXNDME". Built with
  `toilet -f mono12 "NIXNDME"` — a font-image-transcode approach was tried
  first and looked noisy/illegible once actually running as the
  screensaver; a purpose-built block-letter banner tool held up much
  better. Also **not** pulled in by `omarchy theme install`. To restore on
  a fresh machine:

  ```sh
  cp branding/screensaver.txt ~/.config/omarchy/branding/screensaver.txt
  omarchy-launch-screensaver force   # preview it immediately
  ```
