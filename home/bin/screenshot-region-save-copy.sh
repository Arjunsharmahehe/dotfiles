#!/usr/bin/env bash
# screenshot-region-save-copy - capture a region, save it and copy to clipboard.
#
#   --tmp (default): save to ${TMPDIR:-/tmp} (ephemeral, cleared on reboot)
#   --keep         : save to ~/Pictures/Screenshots (persistent)
#
#   - prompts for an interactive region selection via slurp
#   - puts the same image on the clipboard (wl-clipboard)

set -euo pipefail

MODE="tmp"
if [[ "${1:-}" == "--keep" ]]; then
    MODE="keep"
elif [[ "${1:-}" == "--tmp" || "${1:-}" == "" ]]; then
    MODE="tmp"
fi

if [[ "$MODE" == "keep" ]]; then
    DIR="$HOME/Pictures/Screenshots"
    LABEL="Pictures/Screenshots (kept)"
else
    DIR="${TMPDIR:-/tmp}"
    LABEL="tmp (ephemeral)"
fi
mkdir -p "$DIR"

# Let the user release SUPER/SHIFT before slurp grabs the mouse.
# Otherwise SUPER+left-drag is seen as Hyprland window-drag and floats the window.
sleep 0.35

# Silent exit on cancel (ESC / right-click). Without this, `set -e` + slurp's
# non-zero exit spams an error and `grim -g ""` fails.
if ! GEO=$(slurp -d); then
    exit 0
fi

FILE="$DIR/screenshot-$(date +%Y%m%d-%H%M%S).png"
# Avoid overwriting on rapid double-shots within the same second.
if [[ -e "$FILE" ]]; then
    FILE="$DIR/screenshot-$(date +%Y%m%d-%H%M%S-%N).png"
fi

grim -g "$GEO" - | tee "$FILE" | wl-copy

notify-send "Screenshot" "Saved to $FILE ($LABEL) and copied to clipboard"
