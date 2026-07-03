#!/usr/bin/env bash
set -euo pipefail

BOTTLES="${HOME}/.local/share/jonuk/compat/bottles"
mkdir -p "$BOTTLES"

# Create default Jonuk Windows bottle
WINEPREFIX="${BOTTLES}/jonuk-default" wine-staging --version >/dev/null 2>&1 || true

cat > "${HOME}/.config/jonuk/compat.conf" <<'EOF'
[jonuk]
default_bottle=jonuk-default
dxvk=enabled
vkd3d=enabled
verb_install=auto
EOF
