#!/usr/bin/env bash
set -euo pipefail

ISO="${1:-artifacts/Jonuk-OS-latest-amd64.iso}"
if [ ! -f "$ISO" ]; then
  echo "Missing ISO: $ISO"
  exit 1
fi

NAME="jonuk-os-test"
MEM=8192
CPUS=4
DISK="${HOME}/.local/share/jonuk/vm/${NAME}.qcow2"
mkdir -p "$(dirname "$DISK")"

if [ ! -f "$DISK" ]; then
  qemu-img create -f qcow2 "$DISK" 64G
fi

qemu-system-x86_64 \
  -machine q35,accel=tcg \
  -smp "$CPUS" -m "${MEM}M" \
  -drive file="$DISK",if=virtio,format=qcow2,auto-read-only=off \
  -cdrom "$ISO" \
  -boot order=cd \
  -netdev user,id=net0 \
  -device virtio-net-pci,netdev=net0 \
  -display gtk,zoom-to-fit=on \
  -no-reboot
