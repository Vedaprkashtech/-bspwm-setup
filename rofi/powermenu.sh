#!/bin/bash

# Power menu options
shutdown=" Shutdown"
reboot=" Reboot"
lock=" Lock"
suspend="⏾ Suspend"
logout=" Logout"

# Show rofi menu
chosen=$(echo -e "$lock\n$suspend\n$logout\n$reboot\n$shutdown" | \
    rofi -dmenu \
         -p "Power" \
         -theme ~/.config/rofi/launcher.rasi \
         -lines 5 \
         -width 200)

case "$chosen" in
    "$shutdown")  systemctl poweroff ;;
    "$reboot")    systemctl reboot ;;
    "$lock")      betterlockscreen -l || i3lock -c 1e2128 ;;
    "$suspend")   systemctl suspend ;;
    "$logout")    bspc quit ;;
esac
