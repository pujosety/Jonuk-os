#!/usr/bin/env bash
set -euo pipefail

mkdir -p "${HOME}/.local/share/jonuk/wallpapers"
if [ ! -f "${HOME}/.local/share/jonuk/wallpapers/default.png" ]; then
  echo "[wallpapers] no default wallpaper; run generator"
  "${HOME}/.local/bin/generate-wallpaper.sh" || true
fi
