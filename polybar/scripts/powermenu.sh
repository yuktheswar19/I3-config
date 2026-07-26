#!/usr/bin/env bash
options="Lock\nLogout\nReboot\nShutdown"
chosen=$(echo -e "$options" | rofi -dmenu -i -p "Power" -theme ~/.config/rofi/launchers/type-1/style-1.rasi)

case "$chosen" in
    Lock) i3lock ;;
    Logout) i3-msg exit ;;
    Reboot) systemctl reboot ;;
    Shutdown) systemctl poweroff ;;
esac
