# Jonuk OS — Preparation & Environment Setup

## 1. Project Structure Final
```text
C:/Users/Pujo/jonuk-os/
  development/
    src/
    tools/
    scratch/
    logs/
    workspace/
  github/
    releases/
  docs/
    PREPARATION.md
    REQUIREMENTS.md
    TOOLCHAIN.md
    RESEARCH.md
    ARCHITECTURE.md
    ROADMAP.md
    MILESTONES.md
    TESTING.md
  scripts/
  livecd/
  calamares/
  ai-nexus/
  ai-assistant/
  jonuk-desktop/
  packages/
```

## 2. Environment Target
- Host: Windows 10/11
- Build: WSL2 Ubuntu 22.04 LTS
- Runtime target: Ubuntu 22.04 LTS HWE live medium + installed system
- Installer: Calamares
- Desktop: Qt 6 / Wayland-first
- AI runtime: Python 3.10 + PyTorch CPU/llama.cpp
- Windows compat: Wine-staging + Winetricks + DXVK/VKD3D
