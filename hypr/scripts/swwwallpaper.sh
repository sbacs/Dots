#!/bin/bash

# Wallpaper script using wallust for color extraction

# Import D-Bus session for GUI apps
export DBUS_SESSION_BUS_ADDRESS="${DBUS_SESSION_BUS_ADDRESS:-unix:path=/run/user/$(id -u)/bus}"

if [ -z "$DBUS_SESSION_BUS_ADDRESS" ] && command -v systemctl &> /dev/null; then
    export DBUS_SESSION_BUS_ADDRESS=$(systemctl --user show-environment | grep "^DBUS_SESSION_BUS_ADDRESS=" | cut -d= -f2-)
fi

# LOGGING SETUP
LOG_FILE="$HOME/.config/hypr/scripts/wallpaper.log"
exec 1>>"$LOG_FILE" 2>&1
echo "=== Script started at $(date) ==="

set -x

export PATH="/usr/local/bin:/usr/bin:/bin:/usr/sbin:$HOME/.local/bin:$HOME/.cargo/bin"

# ------------------------------
# CONFIG
# ------------------------------
WALLPAPER_DIR="$HOME/.config/hypr/wallpapers"
SCRIPTS_DIR="$HOME/.config/hypr/scripts"

echo "Starting wallpaper change process..."

# ------------------------------
# PICK WALLPAPER (random or from argument)
# ------------------------------
if [ -n "$1" ]; then
    WALLPAPER="$1"
    echo "Using wallpaper from argument: $WALLPAPER"
else
    WALLPAPER="$(find "$WALLPAPER_DIR" -type f | shuf -n1)"
    echo "Selected random wallpaper: $WALLPAPER"
fi

# Verify wallpaper exists
if [ ! -f "$WALLPAPER" ]; then
    echo "ERROR: Wallpaper file not found: $WALLPAPER"
    exit 1
fi

# ------------------------------
# ANIMATE WALLPAPER WITH SWWW
# ------------------------------
pgrep swww-daemon || { echo "swww-daemon not running!"; swww-daemon & sleep 2; }

echo "Running swww..."
swww img "$WALLPAPER" \
  --transition-type grow \
  --transition-pos bottom-right \
  --resize crop \
  --transition-duration 1 \
  --transition-fps 60

# ------------------------------
# GENERATE COLORS WITH WALLUST
# ------------------------------
echo "Generating colors with wallust..."

if command -v wallust &> /dev/null; then
    wallust run "$WALLPAPER"
    echo "Colors generated and configs updated"
else
    echo "ERROR: wallust not found. Install with: cargo install wallust"
    exit 1
fi

# ------------------------------
# CREATE SYMLINK TO CURRENT WALLPAPER
# ------------------------------
mkdir -p "$WALLPAPER_DIR/current"
WALLPAPER_LINK="$WALLPAPER_DIR/current/current-wallpaper.png"
ln -sf "$WALLPAPER" "$WALLPAPER_LINK"

# ------------------------------
# RELOAD APPLICATIONS
# ------------------------------
echo "Reloading applications..."

if command -v hyprctl &> /dev/null; then
    hyprctl reload
    echo "Hyprland reloaded"
fi

if pgrep -x waybar > /dev/null; then
    killall waybar
    sleep 0.5
    nohup waybar > /dev/null 2>&1 &
    disown
    echo "Waybar restarted"
fi



if pgrep -x kitty > /dev/null; then
    killall -SIGUSR1 kitty
    echo "Kitty reloaded"
fi

bash "$SCRIPTS_DIR/fastfetch.sh"


echo "Script completed at $(date)"
echo "==========================================="