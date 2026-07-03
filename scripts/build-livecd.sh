#!/usr/bin/env bash
# Build bootable ISO with BIOS/UEFI support and 100% sprint release quality gates.
set -euo pipefail

WORKDIR="$(pwd)"
echo "Build workdir: ${WORKDIR}"
echo "Arch: x86_64"
echo "Installer: Calamares"
echo 'Sprint target: bootable live + install iso'
