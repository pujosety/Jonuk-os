#!/usr/bin/env bash
# Reproducible ISO build orchestrator for Jonuk OS.
# Requirements: Ubuntu/Debian host with `live-build`.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BUILD_DIR="${REPO_DIR}/build"
ISO_OUT="${REPO_DIR}/artifacts"

mkdir -p "$BUILD_DIR" "$ISO_OUT"
cd "$BUILD_DIR"

rm -rf config auto includes.chroot hooks local packages docs || true
mkdir -p config/packages
mkdir -p includes.chroot/usr/share/{plymouth/themes/jupiter,grub/themes/jonuk/images} etc hooks/live docs

cp "${REPO_DIR}/livecd/auto/config" auto/config 2>/dev/null || true
cp "${REPO_DIR}/livecd/profiledef.sh" auto/profiledef.sh 2>/dev/null || true
if [ -d "${REPO_DIR}/livecd/apt" ]; then
  mkdir -p config/archives
  cp "${REPO_DIR}/livecd/apt/sources.list" config/archives/sources.list 2>/dev/null || true
  cp "${REPO_DIR}/livecd/apt/sources.list.d/"* config/archives/ 2>/dev/null || true
fi
if [ -f "${REPO_DIR}/livecd/packages.x86_64" ]; then
  cp "${REPO_DIR}/livecd/packages.x86_64" config/package-lists/jonuk.list 2>/dev/null || true
fi
if [ -d "${REPO_DIR}/livecd/hooks" ]; then
  for f in "${REPO_DIR}/livecd/hooks/"*.hook.chroot; do
    [ -f "$f" ] || continue
    install -D -m 0755 "$f" "hooks/$(basename "$f")" 2>/dev/null || true
  done
  for f in "${REPO_DIR}/livecd/hooks/config/"*; do
    [ -f "$f" ] || continue
    mkdir -p "hooks/config"
    install -D -m 0644 "$f" "hooks/config/$(basename "$f")" 2>/dev/null || true
  done
fi
if [ -d "${REPO_DIR}/livecd/includes.chroot" ]; then
  cp -a "${REPO_DIR}/livecd/includes.chroot/." includes.chroot 2>/dev/null || true
fi
mkdir -p config/bootloader config/binary_checksum config/binary.conf
[ -f "${REPO_DIR}/calamares/branding/style.qss" ] && \
  install -D -m 644 "${REPO_DIR}/calamares/branding/style.qss" config/branding/style.qss 2>/dev/null || true

cp "${REPO_DIR}/CHANGELOG.md" docs/CHANGELOG.md 2>/dev/null || true
cp "${REPO_DIR}/RELEASE_NOTES.md" docs/RELEASE_NOTES.md 2>/dev/null || true

set +e
lb clean
LB_EXIT=0
lb build || LB_EXIT=$?
set -e

if [ "$LB_EXIT" -ne 0 ]; then
  echo "live-build failed with exit ${LB_EXIT}"
  exit "${LB_EXIT}"
fi

ISO="$(ls -t "${BUILD_DIR}/"*.iso 2>/dev/null | head -n1 || true)"
if [ -z "${ISO}" ] || [ ! -f "${ISO}" ]; then
  echo "No ISO produced under ${BUILD_DIR}"
  exit 1
fi

cp -f "${ISO}" "${ISO_OUT}/Jonuk-OS-latest-amd64.iso"
bash "${REPO_DIR}/scripts/checksum.sh" "${ISO_OUT}/Jonuk-OS-latest-amd64.iso"
echo "Artifacts written to ${ISO_OUT}"
