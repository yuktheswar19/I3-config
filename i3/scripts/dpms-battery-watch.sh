#!/usr/bin/env bash
# Shorter screen-blank timeout on battery to save power; longer on AC.

apply() {
    xset +dpms
    if [ "$(cat /sys/class/power_supply/ADP1/online)" = "1" ]; then
        xset dpms 600 900 1200   # AC: blank after 10/15/20 min
    else
        xset dpms 120 180 300    # Battery: blank after 2/3/5 min
    fi
}

apply
udevadm monitor -u -s power_supply | while read -r _; do
    apply
done
