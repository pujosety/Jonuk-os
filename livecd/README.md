# LiveCD / ISO Build Environment

## Base strategy
Primary base: Ubuntu LTS-based live environment
This folder contains package lists, profiles, hooks, and instructions.

## Files

### packages.x86_64
- Base system
- Xorg/Wayland stack
- Display/compositor dependencies
- Calamares installer
- Windows compatibility layer
- AI Nexus components
- Jonuk UI/themes and branding

### profiledef.sh
- ISO labeling and naming

### isolinux / grub
- Bootloaders for BIOS/UEFI

## Build scripts
See ../scripts/build-iso.sh