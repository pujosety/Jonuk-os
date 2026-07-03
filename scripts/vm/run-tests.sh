#!/usr/bin/env bash
set -euo pipefail

echo "=== Jonuk OS VM Test Harness ==="
echo "Run QEMU and VirtualBox boot tests."

set +e
bash "$(dirname "$0")/qemu-test.sh" "$@"
QEMU_EXIT=$?
bash "$(dirname "$0")/virtualbox-test.sh" "$@"
VB_EXIT=$?
set -e

echo "QEMU exit=${QEMU_EXIT}"
echo "VirtualBox exit=${VB_EXIT}"

if [ "$QEMU_EXIT" -ne 0 ] || [ "$VB_EXIT" -ne 0 ]; then
  echo "VM boot test failures detected"
  exit 2
fi

echo "VM boot tests passed"
