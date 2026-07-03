#!/usr/bin/env bash
set -euo pipefail

echo "=== Jonuk OS Validation ==="
bash "$(dirname "$0")/validate-packages.sh" "$(pwd)/packages"
python3 "$(dirname "$0")/check-tree.py"
