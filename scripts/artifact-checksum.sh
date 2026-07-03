#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <iso-path>"
  exit 1
fi
ISO="$1"
if [ ! -f "$ISO" ]; then
  echo "Missing ISO: $ISO"
  exit 1
fi

SUM="$(sha256sum "$ISO" | awk '{print $1}')"
printf "%s  %s\n" "$SUM" "$(basename "$ISO")" | tee "${ISO}.sha256"
