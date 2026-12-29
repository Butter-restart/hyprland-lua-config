#!/usr/bin/env bash
# Skip if default sink is muted
wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q MUTED && exit 0

if command -v canberra-gtk-play >/dev/null 2>&1; then
    canberra-gtk-play -i message-new-instant 2>/dev/null || true
elif [ -f /usr/share/sounds/freedesktop/stereo/message-new-instant.oga ] && command -v pw-play >/dev/null 2>&1; then
    pw-play /usr/share/sounds/freedesktop/stereo/message-new-instant.oga >/dev/null 2>&1 &
fi
