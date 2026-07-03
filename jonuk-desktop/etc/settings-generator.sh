#!/usr/bin/env bash
set -euo pipefail

mkdir -p "${HOME}/.config/jonuk"
cat > "${HOME}/.config/jonuk/settings.ini" <<'EOF'
[general]
theme=JonukDark
blur=true
animations=true
wallpaper=${HOME}/.local/share/jonuk/wallpapers/default.png
EOF
