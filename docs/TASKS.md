# Daftar Tugas Pengembangan Jonuk OS
Urutan wajib dijalankan bertahap. Setiap tugas punya deliverable yang bisa diverifikasi.

---

## Tugas 1 — Build Environment & Portable Scripts
**Tujuan:** Repo ISO bisa di-build ulang dari awal tanpa manual editing.
- [x] Struktur repo dasar
- [ ] LiveCD config lengkap (`auto/`, `hooks/`, `includes.chroot`)
- [ ] Calamares branding assets (logo, wallpaper dummy, QSS)
- [ ] Script build ISO (`scripts/build-iso.sh`) bisa dijalankan headless
- [ ] Script validasi tree (`scripts/validate.sh`)
- [ ] GitHub Actions workflow untuk build

**Deliverable:** `scripts/build-iso.sh` berhasil jalan di Linux VM mock.

---

## Tugas 2 — Base System Config
**Tujuan:** Live ISO bootable dengan OS identity Jonuk.
- [ ] `/etc/os-release`, `/etc/issue`, `/etc/lsb-release`
- [ ] `livecd/apt/sources.list` Ubuntu Jammy
- [ ] Base package install script (non-interactive)
- [ ] GRUB theme minimal
- [ ] Plymouth splash dummy

**Deliverable:** Live ISO boot ke prompt/login.

---

## Tugas 3 — Jonuk Desktop Runtime
**Tujuan:** Tampilan desktop khas Jonuk + blur/dock/launcher.
- [ ] `ai-nexus/` runtime wrapper (shell + profile)
- [ ] Default wallpaper generator script
- [ ] Session startup script
- [ ] Compositor config placeholder
- [ ] Dock/Launcher hook scripts

**Deliverable:** `start-jonuk-session.sh` berjalan.

---

## Tugas 4 — Windows Compatibility Layer
**Tujuan:** Instal EXE/MSI bisa dijalankan.
- [ ] `packages/compat.lst` lengkap (wine + dxvk + vkd3d)
- [ ] Preset: browser, office, IDE, game
- [ ] `ai-assistant/compat-assistant/` scripts + log parser
- [ ] Dependency auto-install helper

**Deliverable:** `winetricks` berjalan headless.

---

## Tugas 5 — AI Nexus Runtime
**Tujuan:** AI Assistant lokal bisa jalan.
- [ ] `ai-nexus/` packaging scripts
- [ ] `manifest.json` + `nexus-profile.json` final
- [ ] Model mirror policy + downloader script
- [ ] Log directory policy

**Deliverable:** Ollama/llama.cpp bisa diinstal via script.

---

## Tugas 6 — Calamares Installer Integration
**Tujuan:** Installer bisa jalan end-to-end.
- [ ] Module sequence + branding QSS
- [ ] Post-install scripts: user creation, bootloader, services
- [ ] EFI/BIOS GRUB entries
- [ ] Partition policy: GPT/MBR, BTRFS/EXT4, LUKS

**Deliverable:** Calamares bisa install di QEMU.

---

## Tugas 7 — ISO Build + Validation Automation
**Tujuan:** Build reproducible + checksum + release assets.
- [ ] Checksum generator script
- [ ] CHANGELOG + RELEASE_NOTES generator
- [ ] Multi-arch awareness (only amd64 for now)
- [ ] Artifact signing placeholder

**Deliverable:** `.github/workflows/build.yml` menghasilkan ISO + SUM.

---

## Tugas 8 — QA/VM Testing Harness
**Tujuan:** Semua skenario testing bisa dijalankan otomatis.
- [ ] QEMU boot + install automation (expect/screen)
- [ ] VirtualBox unattended install script
- [ ] Each test: BIOS, UEFI, live, installer, GPT/MBR

**Deliverable:** `scripts/vm-test.sh` menjalankan QEMU unattended.

---

## Tugas 9 — Release Pipeline
**Tujuan:** Publish GitHub release + konten publik.
- [ ] Git tag script
- [ ] GitHub release via CLI
- [ ] Konten rori.or.id deployment policy (tanpa URL fic/fabricated)
- [ ] Release notes + changelog publish

**Deliverable:** `scripts/release.sh` menghasilkan GitHub Release.

---

## Eksekusi Saat Ini
Mulai dari **Tugas 1**, item Yang Belum.
