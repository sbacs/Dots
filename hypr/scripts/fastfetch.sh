#!/bin/bash
FASTFETCH_CONFIG="$HOME/.config/fastfetch/config.jsonc"

# --- Pick random logo ---
LOGO_DIR="$HOME/.config/fastfetch"
RANDOM_LOGO=$(find "$LOGO_DIR" -maxdepth 1 -type f -name "*.txt" | shuf -n 1)

cat > "$FASTFETCH_CONFIG" << EOF
{
  "$schema": "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json",
  "logo": {
    "source": "${RANDOM_LOGO}",
    "color": {
      "1": "white",
      "2": "white",
      "3": "white",
      "4": "white",
      "5": "white",
      "6": "white",
      "7": "white",
      "8": "white"
    },
    "padding": {
      "right": 2
    }
  },
  "display": {
    "bar": {
      "char.elapsed": "/",
      "char.total": "/",
      "width": 20
    },
    "percent": {
      "type": 3,
      "color": {
        "green": "green",
        "yellow": "yellow"
      },
      "ndigits": 2
    },
    "key": {
      "width": 15
    },
    "color": "",
    "separator": " ~> "
  },
  "modules": [
    "break",
    "break",
    "break",
    "break",
    {
      "type": "title",
      "format": "{6}{7}{#green}{8}{#}"
    },
    "separator",
    {
      "type": "os",
      "format": "{#blue}{2}{#}{?6}({#green}{6}{#}){?} {?12}{12}{?}"
    },
    "kernel",
    "shell",
    "terminal",
    {
      "type": "localip",
      "showMac": true,
      "compact": true
    },
    "uptime",
    "break",
    {
      "type": "cpu",
      "showPeCoreCount": true,
      "temp": true
    },
    "gpu",
    {
      "type": "memory",
      "key": "RAM"
    },
    {
      "type": "disk"
    },
    "break",
    {
      "type": "media",
      "format": "{5}: <{#underline_yellow}{1}{#}> {?3}by {#1}{3}{#}{?}"
    },
    {
      "type": "sound",
      "format": "{2:15} {5} {3}"
    },
    "break",
    "colors"
  ]
}

EOF

if [ -f "$FASTFETCH_CONFIG" ]; then
    echo "✓ Fastfetch config generated: $FASTFETCH_CONFIG"
    echo "✓ Using logo: $RANDOM_LOGO"
else
    echo "✗ ERROR: Fastfetch config not created!"
    exit 1
fi
