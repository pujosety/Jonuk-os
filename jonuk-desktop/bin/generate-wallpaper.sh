#!/usr/bin/env bash
# Generate default gradient wallpaper based on time-of-day.
set -euo pipefail

OUT="${1:-${HOME}/.local/share/jonuk/wallpapers/default.png}"
mkdir -p "$(dirname "$OUT")"

echo "[jonuk-desktop] wallpaper stub -> $OUT"
