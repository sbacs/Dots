#!/bin/bash

# Waybar theme generator
# Usage: theme_waybar.sh BG FG MAIN MAIN_CONTRAST MAIN_DARK MAIN_LIGHTER WALLPAPER

BG="$1"
FG="$2"
MAIN="$3"
MAIN_CONTRAST="$4"
MAIN_DARK="$5"
MAIN_LIGHTER="$6"
WALLPAPER="$7"

BGTRANS=$BG"CC"

CSS_FILE="$HOME/.config/gtk-4.0/colors.css"

echo "Generating Waybar theme..."

CSS_TEMP="${CSS_FILE}.tmp"
mkdir -p "$(dirname "$CSS_FILE")"

cat > "$CSS_TEMP" <<EOF
/* Auto-generated from wallpaper: $(basename "$WALLPAPER") */
/* Generated at $(date) */

@define-color --background $BG;
@define-color --background-tran $BGTRANS;
@define-color --foreground $FG;
@define-color --main $MAIN;
@define-color --main-contrast $MAIN_CONTRAST;
@define-color --main-dark $MAIN_DARK;
@define-color --main-lighter $MAIN_LIGHTER;
EOF

mv "$CSS_TEMP" "$CSS_FILE"

if [ -f "$CSS_FILE" ]; then
    echo "✓ Waybar CSS generated: $CSS_FILE"
else
    echo "✗ ERROR: Waybar CSS not created!"
    exit 1
fi
