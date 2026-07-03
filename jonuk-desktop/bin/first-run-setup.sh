#!/usr/bin/env bash
set -euo pipefail

echo "[jonuk-desktop] First-run setup"
mkdir -p \
  "${HOME}/.config/autostart" \
  "${HOME}/.config/jonuk" \
  "${HOME}/.local/share/jonuk"{/themes,/wallpapers,/logs}

if [ -x "${HOME}/.local/bin/jonuk-session.sh" ]; then
  "${HOME}/.local/bin/jonuk-session.sh" || true
fi
