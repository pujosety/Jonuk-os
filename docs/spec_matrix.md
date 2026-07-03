# Jonuk OS Spec Matrix

## Ditentukan Ulang
- **Nama:** Jonuk OS
- **Target:** desktop distro class
- **Primary goal:** aplikasi berbayar/propietary berjalan maksimal
- **Secondary goal:** AI Native, troubleshooting, dan install assistant
- **Base package layer:** pakai distro mayor sebagai jantung (`ubuntu` default, `debian` variant opsional)
- **Installer:** Calamares
- **UUID requirement:** harus ada UUID jonuk-os biar tidak bentrok
- **Spesifikasi lain:** desktop premium, jam kerja 100%

## Modul
- livecd: build environment ISO
- calamares: installer config, branding, modules
- packages: module list, constraints, and policy
- ai-nexus: AI layer packages
- ai-assistant: post-install AI assistant packaging
- scripts: build, validation, packaging automation

## Guidance
- Windows Compatibility Layer = wajib utama
- GPU, Audio, Network, Input, Fonts, Codec wajib base
- Calamares default = guided + manual partition
- GRUB support BIOS/UEFI
- Kontrol dokumentasi: docs releases, changelogs, checklist test