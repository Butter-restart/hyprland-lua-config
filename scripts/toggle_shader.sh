#!/usr/bin/env bash
SHADER="$HOME/.config/hypr/scripts/v1_hud.glsl"
CURRENT=$(hyprctl getoption decoration:screen_shader | awk 'NR==1{print $2}')

if [ "$CURRENT" = "[[EMPTY]]" ] || [ -z "$CURRENT" ]; then
    hyprctl keyword decoration:screen_shader "$SHADER"
    dunstify -u low "V1 // SHADER" "Tactical CRT overlay: ONLINE"
else
    hyprctl keyword decoration:screen_shader "[[EMPTY]]"
    dunstify -u low "V1 // SHADER" "Tactical CRT overlay: OFFLINE"
fi
