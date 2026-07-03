#!/usr/bin/env bash
# Simple jonuk-os QA runner intended for local VM workflows.
set -euo pipefail

set -e
python3 scripts/check-tree.py
bash scripts/validate-packages.sh packages
bash scripts/validate.sh
set +e

echo "[QA] complete"
