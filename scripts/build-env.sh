#!/usr/bin/env bash
set -euo pipefail

BUILD_DIR="${1:-/tmp/jonuk-os-build}"
mkdir -p "$BUILD_DIR"

lb clean 2>/dev/null || true

mkdir -p auto \
  config/binary \
  config/binary_checksums \
  config/binary.conf \
  config/bootloader \
  config/package-lists \
  config/hooks/live

cp scripts/build-iso.sh config/binary/qemu-iso 2>/dev/null || true
