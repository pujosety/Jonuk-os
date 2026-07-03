#!/usr/bin/env bash
set -euo pipefail

ISO="${1:-artifacts/Jonuk-OS-latest-amd64.iso}"
if [ ! -f "$ISO" ]; then
  echo "Missing ISO: $ISO"
  exit 1
fi

VERSION="$(grep -E 'VERSION=' livecd/includes.chroot/etc/os-release | head -n1 | sed -E 's/.*=([0-9.]+)/\1/')"
[ -n "$VERSION" ] || VERSION="0.1.0"

BASENAME="Jonuk-OS-${VERSION}-amd64"
TARGET="${BASENAME}.iso"
SUM="${TARGET}.sha256"
SHA="$(sha256sum "$ISO" | awk '{print $1}')"

mkdir -p github/releases/v${VERSION}
cp -f "$ISO" "github/releases/v${VERSION}/${TARGET}"
printf "%s  %s\n" "$SHA" "$TARGET" > "github/releases/v${VERSION}/SHA256SUMS"
cp -f CHANGELOG.md "github/releases/v${VERSION}/CHANGELOG.md"
cp -f RELEASE_NOTES.md "github/releases/v${VERSION}/RELEASE_NOTES.md"
cp -f docs/INSTALLATION_GUIDE.md "github/releases/v${VERSION}/INSTALLATION_GUIDE.md"

cat > "github/releases/v${VERSION}/KNOWN_ISSUES.md" <<'EOF'
# Known Issues
- Placeholder only; replace after testing.
EOF

echo "Release assets staged: github/releases/v${VERSION}"
