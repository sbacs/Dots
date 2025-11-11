#!/bin/bash

# Rofi theme generator
# Usage: theme_rofi.sh BG FG MAIN MAIN_CONTRAST MAIN_DARK MAIN_LIGHTER WALLPAPER

BG="$1"
FG="$2"
MAIN="$3"
MAIN_CONTRAST="$4"
MAIN_DARK="$5"
MAIN_LIGHTER="$6"
WALLPAPER="$7"

ROFI_GLOBALS="$HOME/.config/rofi/colors.rasi"

echo "Generating Rofi theme..."

ROFI_TEMP="${ROFI_GLOBALS}.tmp"
mkdir -p "$(dirname "$ROFI_GLOBALS")"

cat > "$ROFI_TEMP" <<EOF
/* Auto-generated from wallpaper: $(basename "$WALLPAPER") */
/* Generated at $(date) */

* {
    background: $BG;
    foreground: $FG;
    main-br: $MAIN;
    select-bg: $MAIN_DARK;
    select-fg: $MAIN_CONTRAST;
    main-light: $MAIN_LIGHTER;
}
EOF

mv "$ROFI_TEMP" "$ROFI_GLOBALS"

if [ -f "$ROFI_GLOBALS" ]; then
    echo "✓ Rofi theme generated: $ROFI_GLOBALS"
else
    echo "✗ ERROR: Rofi theme not created!"
    exit 1
fi
