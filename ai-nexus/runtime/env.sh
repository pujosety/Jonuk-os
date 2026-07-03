#!/usr/bin/env bash
set -euo pipefail

set -a
# shellcheck disable=SC1090
[ -f "${HOME}/.config/jonuk/ai-nexus.conf" ] && source "${HOME}/.config/jonuk/ai-nexus.conf" || true
set +a

mkdir -p "${HOME}/.local/share/jonuk/ai-nexus/logs"
mkdir -p "${HOME}/.local/share/jonuk/ai-nexus/models"

RUNTIME="${AI_NEXUS_RUNTIME:-llama.cpp}"
MODELS_DIR="${AI_NEXUS_MODELS:-${HOME}/.local/share/jonuk/ai-nexus/models}"

echo "[ai-nexus] runtime=${RUNTIME} models_dir=${MODELS_DIR}"
echo "[ai-nexus] local-only mode active by default"
