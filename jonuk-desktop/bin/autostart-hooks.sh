#!/usr/bin/env bash
set -euo pipefail

mkdir -p "${HOME}/.config/autostart"
cat > "${HOME}/.config/autostart/jonuk-launcher.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Jonuk Launcher
Exec=jonuk-launcher
Icon=jonuk-launcher
Terminal=false
Categories=Utility;
EOF

mkdir -p "${HOME}/.config/autostart"
cat > "${HOME}/.config/autostart/jonuk-dock.desktop" <<'EOF'
[Desktop Entry]
Type=Application
Name=Jonuk Dock
Exec=jonuk-dock
Icon=jonuk-dock
Terminal=false
Categories=Utility;
EOF
