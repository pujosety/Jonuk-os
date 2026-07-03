#!/usr/bin/env bash
# Base system identity and non-interactive setup for livecd chroot.
# Intended to run inside chroot during ISO build.
set -euo pipefail

CHROOT_DIR="${1:-chroot}"
if [ ! -d "$CHROOT_DIR" ]; then
  echo "Missing chroot dir: $CHROOT_DIR"
  exit 1
fi

# Identity files
if [ -f "livecd/includes.chroot/etc/os-release" ]; then
  install -D -m 644 livecd/includes.chroot/etc/os-release "${CHROOT_DIR}/etc/os-release"
fi
if [ -f "livecd/includes.chroot/etc/lsb-release" ]; then
  install -D -m 644 livecd/includes.chroot/etc/lsb-release "${CHROOT_DIR}/etc/lsb-release"
fi
if [ -f "livecd/includes.chroot/etc/issue" ]; then
  install -D -m 644 livecd/includes.chroot/etc/issue "${CHROOT_DIR}/etc/issue"
fi
if [ -f "livecd/includes.chroot/etc/hostname" ]; then
  install -D -m 644 livecd/includes.chroot/etc/hostname "${CHROOT_DIR}/etc/hostname"
fi
