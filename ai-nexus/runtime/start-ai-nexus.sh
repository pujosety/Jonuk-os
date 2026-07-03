#!/usr/bin/env bash
set -euo pipefail

set -a
[ -f "${HOME}/.config/jonuk/ai-nexus.conf" ] && source "${HOME}/.config/jonuk/ai-nexus.conf" || true
set +a

RUN="${1:-local}"
case "$RUN" in
  local)
    "${HOME}/.local/bin/jonuk-first-run.sh" > "${HOME}/.local/share/jonuk/ai-nexus/logs/bootstrap.log" 2>&1 || true
    ;;
  *)
    echo "Unknown runtime mode: ${RUN}"
    exit 1
    ;;
esac
