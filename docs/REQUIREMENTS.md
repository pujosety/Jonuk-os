# Jonuk OS — Requirements and Dependencies

## Host Requirements
- Windows 10/11
- WSL2 enabled
- 16 GB RAM minimum
- 100 GB free disk
- Git for Windows
- Python 3.10+
- Node.js 18+
- VSCode or editor

## WSL2 Ubuntu 22.04 Build Requirements
- live-build, lb, xorriso, squashfs-tools, rsync, syslinux, isolinux
- calamares, cmake, ninja-build, pkg-config
- Qt 6 toolchain: qt6-base-dev, qt6-declarative-dev, qt6-quick-templates2, qt6-shadertools, qt6-scxml, qt6-5compat-dev, qt6-graphics, qt6-gtk3, qt6-wayland, qt6-wayland-dev
- KDE Frameworks 6: kf6-coreaddons-dev, kf6-config-dev, kf6-i18n-dev, kf6-kio-dev, kf6-notifications-dev
- libqt6svg6-dev
- Bootloader: grub-pc, grub-efi-amd64, grub-efi-amd64-bin, grub-efi-amd64-signed, grub-common, shim-signed, mokutil
- Plymouth stack: plymouth, plymouth-themes
- Graphics: xorg, xserver-xorg-*, mesa-va-drivers, mesa-vdpau-drivers, vulkan-tools, libvulkan1, libdrm2, libgbm1, wayland, xwayland
- Multimedia/audio: gstreamer1.0-plugins-*, pipewire, wireplumber, pulseaudio, ffmpeg
- Input/U2F: xinput, xserver-xorg-input-libinput, libinput10, libu2f-udev
- Storage/partition: parted, gparted, dosfstools, mtools, btrfs-progs, e2fsprogs, lvm2, cryptsetup, mdadm, udisks2, ntfs-3g, exfatprogs, xfsprogs
- Network: network-manager, wireless-tools, iw, wpasupplicant, rfkill, bluez
- Terminal/tools: kitty, alacritty, neovim, tmux, htop, fastfetch, git, curl, wget, xz-utils, unzip, zip, jq, python3, python3-pip, python3-venv
- AI: python3-pytorch, python3-torchvision, python3-torchaudio, python3-transformers, python3-accelerate, python3-sentencepiece, python3-opencv-python, tesseract-ocr, espeak-ng, portaudio19-dev, libasound2
- Node tooling: nodejs, npm
- Fonts/icons: fonts-ubuntu, fonts-firacode, fonts-noto, fonts-noto-color-emoji, papirus-icon-theme, qt6ct, xsettingsd
- Windows compat: wine-staging, winetricks, dxvk, vkd3d-proton

## Verification Commands
```bash
git --version
python3 --version
node --version
wsl --version
wsl --list --verbose
lb --version
calamares --version
grub-install --version
qemu-system-x86_64 --version
VBoxManage --version
wine --version
winetricks --version
plymouth --version
qmake6 --version
```
