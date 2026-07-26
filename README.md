# I3-config

My i3 window manager setup: i3, picom (animations/shadows/rounded corners),
polybar, rofi, and wallpaper.

## Setup on a new machine

```sh
git clone git@github.com:yuktheswar19/I3-config.git ~/i3-config
~/i3-config/install.sh
```

This installs the required packages (via `pacman`, Arch-based distros only)
and symlinks each config directory into `~/.config`, so future edits under
`~/.config` are tracked by git directly in this repo.

## Layout

- `i3/` — window manager config + helper scripts
- `picom/` — compositor config (shadows, rounded corners, animations)
- `polybar/` — status bar config + scripts
- `rofi/` — launcher/menu themes and fonts
- `wallpaper/` — desktop background
