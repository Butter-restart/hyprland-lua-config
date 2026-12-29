#!/usr/bin/env bash
set -euo pipefail

OUT_DIR="$HOME/Pictures/Screenshots"
mkdir -p "$OUT_DIR"
FILE="$OUT_DIR/snip-$(date +%Y%m%d-%H%M%S).png"

GEOM="$(slurp -b 09090b88 -c dc2626ff -w 2 2>/dev/null || true)"
[ -z "$GEOM" ] && exit 0

grim -g "$GEOM" - | tee "$FILE" | wl-copy --type image/png
notify-send "V1 // SNIP" "Copied & saved: $(basename "$FILE")"

if command -v satty >/dev/null 2>&1; then
    satty --filename "$FILE" --output-filename "$FILE" --copy-command "wl-copy --type image/png" >/dev/null 2>&1 &
fi
