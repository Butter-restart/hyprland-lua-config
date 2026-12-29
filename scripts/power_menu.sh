#!/usr/bin/env bash
CHOICE=$(printf "Lock\nReboot\nShutdown\nSuspend" | rofi -dmenu -i -p "V1 // POWER")
case "$CHOICE" in
    Lock)     hyprlock ;;
    Reboot)   systemctl reboot ;;
    Shutdown) systemctl poweroff ;;
    Suspend)  systemctl suspend ;;
esac
