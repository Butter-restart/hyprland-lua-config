#!/bin/sh
choice=$(printf 'Lock\nLogout\nReboot\nShutdown' | rofi -dmenu -i -p 'POWER')
case "$choice" in
    Lock) hyprlock ;;
    Logout) hyprctl dispatch 'hl.dsp.exit()' ;;
    Reboot) systemctl reboot ;;
    Shutdown) systemctl poweroff ;;
esac
