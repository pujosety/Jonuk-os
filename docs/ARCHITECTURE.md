# Jonuk OS — Architecture Preview

## System Boundaries
- Host: Windows 10/11 used for docs, scripting, release management, and VM testing
- Build VM: WSL2 Ubuntu 22.04 or dedicated Linux machine
- Live image target: Ubuntu 22.04 LTS HWE userland
- Installer: Calamares
- Display server: Wayland-first with XWayland fallback
- Desktop: Jonuk Desktop runtime on Qt 6 Quick
- Audio: PipeWire + WirePlumber
- Networking: NetworkManager + wpa_supplicant
- Boot: GRUB BIOS/UEFI with SecureBoot support via shim
- AI runtime: local-only model policy, llama.cpp or PyTorch runtime

## Data Flow
- ISO build artifacts flow from `scripts/build-iso.sh` into `artifacts/`
- Release assets flow from `github/releases/` or CI into GitHub Releases
- Installed system flows from Calamares post-install into persistent rootfs

## Packaging Model
- live-build drives base live image
- Calamares handles partition/install
- jonuk-desktop is layered on top via post-install hook
- AI Nexus runtime is separate, opt-in, local-only by default

## Security Model
- Single-user desktop by default
- Sudo required for installer, system changes
- AI model pull requires explicit operator approval
- Windows compat isolated in per-app bottles/trees
