#!/usr/bin/env bash
# Start Jonuk Desktop session
set -euo pipefail

export XDG_CURRENT_DESKTOP=Jonuk
export XDG_SESSION_TYPE=x11
export XDG_SESSION_DESKTOP=jonuk

SESSION_DIR="${HOME}/.local/share/jonuk/sessions"
mkdir -p "$SESSION_DIR" "${HOME}/.config/autostart"

"${HOME}/.local/bin/jonuk-session.sh" > "${SESSION_DIR}/session.log" 2>&1 || true
echo "Jonuk session started"
