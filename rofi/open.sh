#!/usr/bin/env bash
WALLPAPER_DIR="$HOME/.config/hypr/wallpapers"
THUMB_DIR="$HOME/.cache/wall-thumbs"
SCRIPT_DIR="$HOME/.config/hypr/scripts"
MAIN_SCRIPT="$SCRIPT_DIR/swwwallpaper.sh"
THUMB_SIZE=300

mkdir -p "$THUMB_DIR"

hash_file() {
    echo -n "$1" | md5sum | cut -d' ' -f1
}

# Build entries and generate missing thumbnails on-the-fly
entries=""
for wp in "$WALLPAPER_DIR"/*.{jpg,jpeg,png,webp}; do
    [ -f "$wp" ] || continue
    
    hash=$(hash_file "$wp")
    thumb="$THUMB_DIR/$hash.png"
    
    # Generate thumbnail only if it doesn't exist
    if [ ! -f "$thumb" ]; then
        magick "$wp" -resize ${THUMB_SIZE}x${THUMB_SIZE}^ \
            -gravity center -extent ${THUMB_SIZE}x${THUMB_SIZE} \
            "$thumb" 2>/dev/null
    fi
    
    # Use thumbnail if available, otherwise use original
    if [ -f "$thumb" ]; then
        entries+="$wp\x00icon\x1f$thumb\n"
    else
        entries+="$wp\x00icon\x1f$wp\n"
    fi
done

# Launch rofi
selected=$(echo -e "$entries" | rofi -dmenu -p "Wallpaper" -show-icons -i -theme "selector.rasi")

# Apply wallpaper
if [ -n "$selected" ]; then
    "$MAIN_SCRIPT" "$selected"
fi