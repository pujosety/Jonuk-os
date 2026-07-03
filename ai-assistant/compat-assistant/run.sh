#!/usr/bin/env bash
set -euo pipefail

LOGDIR="${HOME}/.local/share/jonuk/ai-nexus/logs"
mkdir -p "$LOGDIR"

if [ $# -eq 0 ]; then
  echo "Usage: $0 <logfile>"
  exit 1
fi
TARGET="$1"
if [ ! -f "$TARGET" ]; then
  echo "Missing logfile: $TARGET"
  exit 1
fi

bash "$(dirname "$0")/analyze.sh" < "$TARGET"
