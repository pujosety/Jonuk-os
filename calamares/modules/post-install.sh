#!/usr/bin/env bash
# Jonuk Calamares post-install entrypoint.
# Runs inside installed system chroot after files are copied.
set -euo pipefail

IFACE="$(ls /sys/class/net 2>/dev/null | grep -E '^(en|wl|eth)' | head -n1 || true)"
if [ -n "$IFACE" ]; then
  echo "[post-install] network iface detected: $IFACE"
fi

echo "[post-install] queued first-run service enabled"
systemctl enable jonuk-first-run.service >/dev/null 2>&1 || true

echo "[post-install] queued grub refresh"
update-grub >/dev/null 2>&1 || true
