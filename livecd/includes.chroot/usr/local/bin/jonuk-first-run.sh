#!/usr/bin/env bash
set -euo pipefail

if [ -x "${HOME}/.local/bin/first-run-setup.sh" ]; then
  "${HOME}/.local/bin/first-run-setup.sh" || true
fi
