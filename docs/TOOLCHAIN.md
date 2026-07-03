# Jonuk OS — Toolchain Detail

## Build Toolchain
- live-build/lb: ISO assembly
- xorriso: ISO9660/UDF hybrid generation
- squashfs-tools: live rootfs compression
- rsync: staging sync
- syslinux/isolinux: legacy BIOS boot
- grub: BIOS + UEFI + SecureBoot capable
- shim-signed + mokutil: UEFI secure boot flow
- calamares: installer framework

## Runtime Stack
- X11 + Wayland compositor stack
- Qt 6.6+
- KDE Frameworks 6 components
- PipeWire + WirePlumber
- NetworkManager + wpa_supplicant
- systemd user units + system services

## AI Runtime
- Python 3.10
- PyTorch CPU runtime
- llama.cpp/ggml or ONNXruntime
- Node.js runtime for tooling

## Windows Compatibility
- Wine-staging runtime
- Winetricks verbs
- DXVK translation layer
- vkd3d-proton Direct3D 12 translation
- ProtonGE optional

## Documentation to Review
- Debian Live System Manual
- Calamares Developer Manual and module API
- Qt 6 Wayland Compositor docs
- WineHQ AppDB/verbs reference
- DXVK README
- PipeWire docs
- systemd.service/systemd.exec/systemd.network
