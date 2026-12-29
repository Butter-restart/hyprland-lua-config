#!/usr/bin/env bash
grep -rhE 'hl\.bind\(' ~/.config/hypr/ \
    | sed -E 's/.*hl\.bind\("([^"]+)".*/\1/' \
    | sort -u \
    | rofi -dmenu -i -p "V1 // BINDS"
