#!/usr/bin/env bash
# Sets up this repo's configs on a fresh machine: installs required packages
# (Arch/pacman) and symlinks each config dir into ~/.config so future edits
# in ~/.config are tracked by git in this repo.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config"

PACKAGES=(
  i3-wm
  picom
  polybar
  rofi
  feh
  dex
  xss-lock
  i3lock
  snixembed
  network-manager-applet
  flameshot
  ghostty
  pipewire-pulse
  ttf-jetbrains-mono-nerd
)

echo "==> Installing packages"
if command -v pacman >/dev/null 2>&1; then
  sudo pacman -S --needed --noconfirm "${PACKAGES[@]}"
else
  echo "pacman not found; skipping package install. Install manually: ${PACKAGES[*]}"
fi

echo "==> Linking configs into $CONFIG_DIR"
mkdir -p "$CONFIG_DIR"
for name in i3 picom polybar rofi wallpaper; do
  target="$CONFIG_DIR/$name"
  src="$REPO_DIR/$name"

  if [ -L "$target" ]; then
    rm "$target"
  elif [ -e "$target" ]; then
    backup="${target}.bak-$(date +%Y%m%d%H%M%S)"
    echo "  existing $target found, moving to $backup"
    mv "$target" "$backup"
  fi

  ln -s "$src" "$target"
  echo "  $target -> $src"
done

chmod +x "$REPO_DIR"/i3/scripts/*.sh
chmod +x "$REPO_DIR"/polybar/*.sh
chmod +x "$REPO_DIR"/polybar/scripts/*.sh
chmod +x "$REPO_DIR"/rofi/launchers/type-1/*.sh

cat <<'EOF'

==> Done.

If you don't have a display manager entry for i3 yet, add one to your
session manager, or start it from an X session (e.g. via ~/.xinitrc):
    exec i3

If you're already inside i3, reload with: mod+Shift+c
EOF
