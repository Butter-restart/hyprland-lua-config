#!/usr/bin/env bash
mapfile -t SINKS < <(wpctl status | awk '/Sinks:/,/Sink endpoints:/' | grep -E '[0-9]+\.' | sed -E 's/.*[* ]+([0-9]+)\.\s+([^\[]+).*/\1|\2/')

if [ "${#SINKS[@]}" -eq 0 ]; then
    notify-send -u critical "V1 // AUDIO" "No PipeWire sinks detected"
    exit 1
fi

CHOICE=$(printf '%s\n' "${SINKS[@]}" | cut -d'|' -f2 | rofi -dmenu -i -p "V1 // SINK")
[ -z "$CHOICE" ] && exit 0

SINK_ID=$(printf '%s\n' "${SINKS[@]}" | awk -F'|' -v c="$CHOICE" '$2 == c {print $1; exit}')
if [ -n "$SINK_ID" ]; then
    wpctl set-default "$SINK_ID"
    notify-send "V1 // AUDIO" "Active sink: $CHOICE"
fi
