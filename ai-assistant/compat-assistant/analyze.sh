#!/usr/bin/env bash
set -euo pipefail

LOGDIR="${HOME}/.local/share/jonuk/ai-nexus/logs"
mkdir -p "$LOGDIR"

read -r -d '' PROMPT || true

# Simple heuristic analyzer until full model runtime is installed.
SUMMARY="$(printf '%s
' "$PROMPT" | grep -E -i 'error|exception|assert|fatal|wine|dll|protontricks|missing|not found' || true)"

if [ -n "$SUMMARY" ]; then
  echo "Detected compatibility/install failure patterns:"
  echo "$SUMMARY"
  echo "Suggested verbs: winetricks, protontricks, vcrun2019, dotnet48, corefonts, dxvk"
else
  echo "No obvious failure pattern found in log snippet."
fi
