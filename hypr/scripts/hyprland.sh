#!/bin/bash
# Hyprland theme generator
# Usage: theme_hyprland.sh BG FG MAIN MAIN_CONTRAST MAIN_DARK MAIN_LIGHTER WALLPAPER
BG="$1"
FG="$2"
MAIN="$3"
MAIN_CONTRAST="$4"
MAIN_DARK="$5"
MAIN_LIGHTER="$6"
WALLPAPER="$7"
HYPR_COLORS="$HOME/.config/hypr/colors.conf"

echo "Generating Hyprland colors..."

# Strip # from colors
BG_STRIP="${BG#"#"}"
FG_STRIP="${FG#"#"}"
MAIN_STRIP="${MAIN#"#"}"
MAIN_CONTRAST_STRIP="${MAIN_CONTRAST#"#"}"
MAIN_DARK_STRIP="${MAIN_DARK#"#"}"
MAIN_LIGHTER_STRIP="${MAIN_LIGHTER#"#"}"

HYPR_TEMP="${HYPR_COLORS}.tmp"
mkdir -p "$(dirname "$HYPR_COLORS")"

cat > "$HYPR_TEMP" <<EOF
# Auto-generated colors from wallpaper: $(basename "$WALLPAPER")
# Generated at $(date)

general {
    col.active_border = rgb(${FG_STRIP})
    col.inactive_border = rgb(${BG_STRIP})
}

EOF

mv "$HYPR_TEMP" "$HYPR_COLORS"

if [ -f "$HYPR_COLORS" ]; then
    echo "✓ Hyprland colors generated: $HYPR_COLORS"
else
    echo "✗ ERROR: Hyprland colors not created!"
    exit 1
fi