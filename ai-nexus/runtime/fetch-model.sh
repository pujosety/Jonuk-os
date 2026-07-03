#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "$0")/env.sh"

DL_URL="https://example.invalid/models/nexus-local-7b.bin"
MODEL_DEST="${HOME}/.local/share/jonuk/ai-nexus/models/nexus-local-7b.bin"

if [ -f "$MODEL_DEST" ]; then
  echo "[models] already downloaded: ${MODEL_DEST}"
  exit 0
fi

echo "[models] download policy: verify mirror policy before enabling"
echo "[models] expected: ${DL_URL}"
echo "[models] target:   ${MODEL_DEST}"
