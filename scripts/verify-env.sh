#!/usr/bin/env bash
# Environment verification script for Jonuk OS development.
set -euo pipefail

echo "=== Jonuk OS Environment Verification ==="
FAIL=0

check_cmd() {
  local name="$1"; shift
  if command -v "$@" >/dev/null 2>&1; then
    echo "[OK] ${name}"
  else
    echo "[FAIL] ${name}"
    FAIL=$((FAIL+1))
  fi
}

check_cmd "Git" git
check_cmd "Python 3" python3
check_cmd "Node.js" node
check_cmd "pip" pip3
check_cmd "WSL" wsl
check_cmd "live-build" lb
check_cmd "xorriso" xorriso
check_cmd "squashfs-tools" mksquashfs
check_cmd "Calamares" calamares
check_cmd "grub-install" grub-install
check_cmd "QEMU" qemu-system-x86_64
check_cmd "VBoxManage" VBoxManage
check_cmd "Wine" wine
check_cmd "Winetricks" winetricks
check_cmd "DXVK" dxvk-info 2>/dev/null || check_cmd "DXVK" vkd3d-proton
check_cmd "Plymouth" plymouth
check_cmd "Qt6 tools" qmake6

if [ "$FAIL" -eq 0 ]; then
  echo "=== Environment OK ==="
  exit 0
else
  echo "=== Environment FAIL: ${FAIL} missing items ==="
  exit 1
fi
