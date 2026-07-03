# Release publish guide for Jonuk OS

## Prereqs
```bash
# GH auth
gh auth login
# GPG if signing
gpg --full-generate-key
```

## Workflow
```bash
bash scripts/qa.sh
bash scripts/artifact-checksum.sh artifacts/Jonuk-OS-latest-amd64.iso
bash scripts/publish-release.sh
bash scripts/git-tag.sh 0.1.0
bash scripts/release.sh 0.1.0
```

## Manual GitHub release fallback
- Open repo releases page
- Upload `github/releases/vX.Y.Z/*`
- Paste release notes from `RELEASE_NOTES.md`
- Publish
