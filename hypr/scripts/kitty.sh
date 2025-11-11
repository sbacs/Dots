#!/bin/bash
# Kitty theme generator - more saturated colors, not brighter
# Usage: theme_kitty.sh BG FG MAIN MAIN_CONTRAST MAIN_DARK MAIN_LIGHTER WALLPAPER


BG="$1"
FG="$2"
MAIN="$3"
MAIN_CONTRAST="$4"
MAIN_DARK="$5"
MAIN_LIGHTER="$6"
WALLPAPER="$7"
KITTY_THEME="$HOME/.config/kitty/colors.conf"

echo "Generating Kitty theme with more saturated colors..."

# Function to increase saturation without brightening
saturate_color() {
  local hex="${1#"#"}"
  local boost="${2:-1.3}"
  
  local r=$((16#${hex:0:2}))
  local g=$((16#${hex:2:2}))
  local b=$((16#${hex:4:2}))
  
  # Calculate average
  local avg=$(( (r + g + b) / 3 ))
  
  # Amplify distance from average to increase saturation
  r=$(awk -v val=$r -v avg=$avg -v boost=$boost 'BEGIN{
    v = avg + (val - avg) * boost
    v = (v < 0) ? 0 : (v > 255) ? 255 : v
    printf("%d", v)
  }')
  g=$(awk -v val=$g -v avg=$avg -v boost=$boost 'BEGIN{
    v = avg + (val - avg) * boost
    v = (v < 0) ? 0 : (v > 255) ? 255 : v
    printf("%d", v)
  }')
  b=$(awk -v val=$b -v avg=$avg -v boost=$boost 'BEGIN{
    v = avg + (val - avg) * boost
    v = (v < 0) ? 0 : (v > 255) ? 255 : v
    printf("%d", v)
  }')
  
  printf "#%02x%02x%02x" $r $g $b
}

# Function to brighten a color
brighten_color() {
  local hex="${1#"#"}"
  local amount="${2:-20}"
  
  local r=$((16#${hex:0:2}))
  local g=$((16#${hex:2:2}))
  local b=$((16#${hex:4:2}))
  
  r=$(( r + amount ))
  g=$(( g + amount ))
  b=$(( b + amount ))
  
  [ $r -gt 255 ] && r=255
  [ $g -gt 255 ] && g=255
  [ $b -gt 255 ] && b=255
  
  printf "#%02x%02x%02x" $r $g $b
}

# Saturate colors moderately and add slight brightness
SAT_FG=$(saturate_color "$FG" 1.3)
SAT_FG=$(brighten_color "$SAT_FG" 20)
SAT_MAIN=$(saturate_color "$MAIN" 1.3)
SAT_MAIN=$(brighten_color "$SAT_MAIN" 20)
SAT_LIGHTER=$(saturate_color "$MAIN_LIGHTER" 1.3)
SAT_LIGHTER=$(brighten_color "$SAT_LIGHTER" 20)

# Create terminal colors
COLOR1=$(saturate_color "$MAIN" 1.2)
COLOR1=$(brighten_color "$COLOR1" 20)
COLOR2=$(saturate_color "$MAIN_LIGHTER" 1.2)
COLOR2=$(brighten_color "$COLOR2" 20)
COLOR3=$(saturate_color "$MAIN" 1.2)
COLOR3=$(brighten_color "$COLOR3" 20)
COLOR4=$(saturate_color "$MAIN" 1.25)
COLOR4=$(brighten_color "$COLOR4" 20)
COLOR5=$(saturate_color "$MAIN_DARK" 1.2)
COLOR5=$(brighten_color "$COLOR5" 20)
COLOR6=$(saturate_color "$MAIN_LIGHTER" 1.2)
COLOR6=$(brighten_color "$COLOR6" 20)

KITTY_TEMP="${KITTY_THEME}.tmp"
mkdir -p "$(dirname "$KITTY_THEME")"

cat > "$KITTY_TEMP" <<EOF
# Auto-generated Kitty theme from wallpaper: $(basename "$WALLPAPER")
# Generated at $(date)
foreground $SAT_FG
background $BG
cursor $SAT_MAIN
cursor_text_color $MAIN_CONTRAST
selection_foreground $MAIN_CONTRAST
selection_background $SAT_MAIN
active_border_color $SAT_MAIN
inactive_border_color $MAIN_DARK
bell_border_color $SAT_LIGHTER
active_tab_foreground $MAIN_CONTRAST
active_tab_background $SAT_MAIN
inactive_tab_foreground $SAT_FG
inactive_tab_background $MAIN_DARK
tab_bar_background $BG

# Terminal colors - More saturated with slight brightness
color0 $BG
color8 $(brighten_color "$(saturate_color "$MAIN_DARK" 1.2)" 15)
color1 $COLOR1
color9 $(brighten_color "$(saturate_color "$COLOR1" 1.15)" 15)
color2 $COLOR2
color10 $(brighten_color "$(saturate_color "$COLOR2" 1.15)" 15)
color3 $COLOR3
color11 $(brighten_color "$(saturate_color "$COLOR3" 1.15)" 15)
color4 $COLOR4
color12 $(brighten_color "$(saturate_color "$COLOR4" 1.15)" 15)
color5 $COLOR5
color13 $(brighten_color "$(saturate_color "$COLOR5" 1.15)" 15)
color6 $COLOR6
color14 $(brighten_color "$(saturate_color "$COLOR6" 1.15)" 15)
color7 $SAT_FG
color15 $(brighten_color "$(saturate_color "$SAT_FG" 1.15)" 15)
EOF

mv "$KITTY_TEMP" "$KITTY_THEME"

if [ -f "$KITTY_THEME" ]; then
    echo "✓ Kitty theme generated: $KITTY_THEME"
else
    echo "✗ ERROR: Kitty theme not created!"
    exit 1
fi