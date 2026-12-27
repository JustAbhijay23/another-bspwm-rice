# abhijay · bspwm rice

An ultra-lightweight, zero-bloat bspwm rice. Two themes (`aline`, `z0mbi3`),
a clickable lemonbar panel, and no picom / eww / polybar bloat.

**Repo:** https://github.com/abhijay/abhijay-dotfiles

> This rice is based on [gh0stzk/dotfiles](https://github.com/gh0stzk/dotfiles),
> which is licensed under the GPL-3.0. This fork is also released under GPL-3.0
> (see `LICENSE`).

## Themes
- `aline` (kept)
- `z0mbi3` (kept)

Switch themes with `RiceSelector` or by editing `~/.config/bspwm/.rice`.

## Panel
A lemonbar panel (`~/.config/bspwm/src/bar.sh`) replaces the former polybar +
eww + picom stack. It shows clickable BSPWM workspaces, the active window
title, RAM, CPU load, battery, volume, Wi-Fi, and a clock. Colors are pulled
dynamically from the active theme's `theme-config.bash`.

## Manual setup (after cloning)
1. Install a lemonbar build with XFT support, e.g. `lemonbar-xft` (AUR).
2. Install a Nerd Font (e.g. JetBrainsMono Nerd Font) referenced in the theme
   configs and in `src/bar.sh`.
3. Run `bspwm` — `bspwmrc` launches the panel automatically.

## License
GPL-3.0. Based on gh0stzk/dotfiles.
