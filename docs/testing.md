# Jonuk OS Testing Matrix

## VM images
- QEMU/KVM: `jonuk-os-test-amd64.qcow2`
- VirtualBox: `jonuk-os-test-amd64.vdi`
- VMware: `jonuk-os-test-amd64.vmdk`

## VM config
- 4 cores
- 8 GB RAM
- 64 GB disk
- Enable EFI where available
- Enable TPM where available

## Checks
- Boot BIOS/EFI: P1
- Boot SecureBoot: optional
- Live session: P1
- Installer: P1
- Reboot/shutdown/suspend: P1
- Clean install: P1
- GPT/MBR: P1
- Custom/auto partition: P1
- EXT4/BTRFS: P1
- Drivers/audio/network/bluetooth/touchpad: P1
- GPU acceleration: P1
- Startup, dock, launcher: P1
- AI Assistant/Windows compat tools: P2

## Bug Fix Policy
- repro
- fix
- rerun related suite
- rerun regression
- document cause and fix
- repeat until no critical bug
