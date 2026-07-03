# Jonuk OS Installation Guide

## Hardware req
- x86_64 CPU
- Minimum 8 GB RAM
- 64 GB storage
- UEFI or BIOS

## Pre-install verification
1. Verify SHA256 sum matches release artifact.
2. Flash the ISO using dd, balenaEtcher, or Rufus for UEFI/BIOS.

## Install steps
1. Boot live Jonuk OS.
2. Launch Calamares.
3. Select target disk and scheme:
   - GPT for UEFI
   - MBR for legacy BIOS
4. Choose EXT4 or BTRFS.
5. Optionally enable LUKS encryption.
6. Complete installation.
7. Reboot.

## Post-install
- Update using apt or Jonuk Software Center.
- Run Jonuk AI Assistant setup if needed.
- Run compat assistant for Windows apps.

## Known issues
- See KNOWN_ISSUES.md in each release.
