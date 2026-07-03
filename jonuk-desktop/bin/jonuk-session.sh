#!/usr/bin/env bash
# Session entrypoint stub
set -euo pipefail

echo "[jonuk-session] session init"
mkdir -p "${HOME}/.config/jonuk"

if command -v jonuk-compositor >/dev/null 2>&1; then
  exec jonuk-compositor
else
  echo "[jonuk-session] compositor not installed; fallback to xfwm4"
  exec xfwm4 --replace
fi
