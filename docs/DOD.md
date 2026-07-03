# Definition of Done Checklist

## Build
- [ ] `scripts/build-iso.sh` produces ISO
- [ ] `scripts/validate.sh` passes
- [ ] `scripts/qa.sh` passes

## Installer
- [ ] Calamares boots & runs
- [ ] GPT/MBR/EFI install paths work
- [ ] Post-install services enabled

## Desktop
- [ ] `start-jonuk-session.sh` runs
- [ ] Autostart entries created
- [ ] Theme tokens applied

## AI
- [ ] AI Nexus runtime bootstraps
- [ ] Compat assistant analyzes logs
- [ ] Model manifest policy approved

## VM
- [ ] QEMU test passes
- [ ] VirtualBox test passes
- [ ] Boot BIOS/UEFI verified

## Release
- [ ] SHA256 generated
- [ ] GitHub release staged
- [ ] Git tag pushed
- [ ] Release notes published
