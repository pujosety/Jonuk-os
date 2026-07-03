#!/usr/bin/env bash
# DOD self-check for Jonuk OS repo.
# Exit 0 if all checks pass, non-zero otherwise.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_DIR"

FAIL=0

check() {
  local desc="$1"; shift
  if "$@" >/dev/null 2>&1; then
    echo "[OK] ${desc}"
  else
    echo "[FAIL] ${desc}"
    FAIL=$((FAIL+1))
  fi
}

echo "=== Jonuk OS DOD Self-Check ==="
check "README exists" test -f README.md
check "LICENSE exists" test -f LICENSE
check "docs/spec_matrix.md exists" test -f docs/spec_matrix.md
check "livecd/packages.x86_64 exists" test -f livecd/packages.x86_64
check "livecd/profiledef.sh exists" test -f livecd/profiledef.sh
check "packages/base.lst exists" test -f packages/base.lst
check "packages/hwe.lst exists" test -f packages/hwe.lst
check "packages/desktop.lst exists" test -f packages/desktop.lst
check "packages/compat.lst exists" test -f packages/compat.lst
check "packages/ai.lst exists" test -f packages/ai.lst
check "build-iso.sh exists" test -f scripts/build-iso.sh
check "qa.sh exists" test -f scripts/qa.sh
check "check-tree.py exists" test -f scripts/check-tree.py
check "livecd includes.chroot os-release exists" test -f livecd/includes.chroot/etc/os-release
check "livecd apt sources.list exists" test -f livecd/apt/sources.list
check "Calamares modules.conf exists" test -f calamares/modules.conf
check "Calamares welcome.conf exists" test -f calamares/modules/welcome.conf
check "Calamares partition.conf exists" test -f calamares/modules/partition.conf
check "Calamares users.conf exists" test -f calamares/modules/users.conf
check "Calamares summary.conf exists" test -f calamares/modules/summary.conf
check "Calamares post-install.conf exists" test -f calamares/modules/post-install.conf
check "Calamares post-install.sh exists" test -f calamares/modules/post-install.sh
check "AI Nexus manifest exists" test -f ai-nexus/manifest.json
check "AI Nexus profile exists" test -f ai-nexus/nexus-profile.json
check "AI Nexus runtime env.sh exists" test -f ai-nexus/runtime/env.sh
check "AI Nexus runtime bootstrap exists" test -f ai-nexus/runtime/bootstrap.sh
check "AI Nexus runtime fetch-model exists" test -f ai-nexus/runtime/fetch-model.sh
check "AI Nexus model-manifest exists" test -f ai-nexus/runtime/model-manifest.json
check "Compat assistant analyze.sh exists" test -f ai-assistant/compat-assistant/analyze.sh
check "Compat assistant run.sh exists" test -f ai-assistant/compat-assistant/run.sh
check "Compat assistant bootstrap.sh exists" test -f ai-assistant/compat-assistant/bootstrap.sh
check "VM qemu-test.sh exists" test -f scripts/vm/qemu-test.sh
check "VM virtualbox-test.sh exists" test -f scripts/vm/virtualbox-test.sh
check "VM run-tests.sh exists" test -f scripts/vm/run-tests.sh
check "Release release.sh exists" test -f scripts/release.sh
check "Release git-tag.sh exists" test -f scripts/git-tag.sh
check "Release publish-release.sh exists" test -f scripts/publish-release.sh
check "Release changelog-generator.sh exists" test -f scripts/changelog-generator.sh
check "Artifact checksum script exists" test -f scripts/artifact-checksum.sh
check "GitHub release directory exists" test -d github/releases

echo "=== Summary ==="
if [ "$FAIL" -eq 0 ]; then
  echo "DOD PASS"
  exit 0
else
  echo "DOD FAIL: ${FAIL} checks failed"
  exit 1
fi
