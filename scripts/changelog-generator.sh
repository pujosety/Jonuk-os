#!/usr/bin/env bash
set -euo pipefail

FROM="${1:-CHANGELOG.md}"
OUT="${2:-github/CHANGELOG.staged.md}"
LAST="$(grep -E '^# Changelog' -n "$FROM" | tail -n1 | cut -d: -f1)"

if [ -n "$LAST" ]; then
  NEXT="$((LAST+1))"
  tail -n +${NEXT} "$FROM" > "$OUT" || true
else
  cp -f "$FROM" "$OUT"
fi
echo "Changelog staged to: ${OUT}"
