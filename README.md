# Nixndme

A dark, frosted-glass [Omarchy](https://omarchy.org/) theme. Charcoal-blue
base (`#0b1219`) with a restrained ice-cyan accent (`#7dd3fc`), tuned for
low-light coding and for not looking like a Christmas tree when someone's
reading your screen over your shoulder at a coffee shop.

Drives the compositor blur/opacity, the bar/lock/menu surfaces, and every
templated app Omarchy themes (terminal, btop, neovim, vscode, etc.) from a
single `colors.toml`.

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
- `icons.theme` — `Yaru-blue-dark`
- `backgrounds/` — 6 wallpapers, all dark (measured 5–30% mean brightness):
  moody photo backgrounds plus two hand-built abstracts (`circuit-grid`,
  `frosted-shards`) matching the palette
- `hypr/looknfeel.lua` — window-manager feel (gaps, rounding, blur,
  inactive-window dim, focus border). **Not** pulled in by `omarchy theme
  install` — that command only clones the theme files above. To restore this
  on a fresh machine, copy it in manually:

  ```sh
  cp hypr/looknfeel.lua ~/.config/hypr/looknfeel.lua
  hyprctl reload
  ```
