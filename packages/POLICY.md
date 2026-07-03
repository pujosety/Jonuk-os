# === Package Policy ===

## Base Policy
- Only install packages where Ubuntu base version has binary proven release artifacts.
- Use apt snapshots when stable mirror has missing transitional artifacts for HWE.
- Every package must be available in `Packages.gz` of target pocket prior to inclusion.

## Structure
- `base.lst`: minimum bootable set
- `hwe.lst`: hardware enablement
- `desktop.lst`: Jonuk desktop dependencies
- `compat.lst`: Windows compatibility layer packages
- `ai.lst`: AI Nexus runtime

## Versioning
- Include package name, version, and source in changelog on each ISO release.
