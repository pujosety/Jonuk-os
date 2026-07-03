#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <version>"
  exit 1
fi
VERSION="$1"
if [[ ! "$VERSION" =~ ^v?[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Invalid semver version: $VERSION"
  exit 1
fi
TAG="v${VERSION#v}"
ISO="artifacts/Jonuk-OS-latest-amd64.iso"
SUM="${ISO}.sha256"

if [ ! -f "$ISO" ] || [ ! -f "$SUM" ]; then
  echo "Missing build artifacts: ${ISO} and ${SUM}"
  exit 1
fi

gh release create "$TAG" \
  "$ISO" \
  "$SUM" \
  CHANGELOG.md \
  RELEASE_NOTES.md \
  docs/INSTALLATION_GUIDE.md \
  --title "Jonuk OS ${TAG}" \
  --generate-notes || gh release create "$TAG" \
  "$ISO" \
  "$SUM" \
  CHANGELOG.md \
  RELEASE_NOTES.md \
  docs/INSTALLATION_GUIDE.md \
  --title "Jonuk OS ${TAG}"

echo "Release published: ${TAG}"
