#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <version>"
  exit 1
fi
VERSION="$1"
TAG="v${VERSION#v}"

git add -A
git commit -m "chore(release): ${TAG}"
git tag -a "$TAG" -m "Jonuk OS ${TAG}"
git push origin main
git push origin "$TAG"

echo "Tag pushed: ${TAG}"
