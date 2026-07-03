#!/usr/bin/env bash
set -euo pipefail

if [ -z "${1:-}" ]; then
  echo "Usage: $0 <file>"
  exit 1
fi

TARGET="$1"
if [ ! -f "$TARGET" ]; then
  echo "Missing file: $TARGET"
  exit 1
fi

sha256sum "$TARGET" | awk '{print $1}' > "${TARGET}.sha256"
printf "Wrote sha256 to: %s\n" "${TARGET}.sha256"
