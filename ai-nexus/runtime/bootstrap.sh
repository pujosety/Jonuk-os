#!/usr/bin/env bash
set -euo pipefail

source "$(dirname "$0")/env.sh"

LOGDIR="${HOME}/.local/share/jonuk/ai-nexus/logs"
mkdir -p "$LOGDIR"

exec > >(tee "${LOGDIR}/bootstrap.log") 2>&1

RUNTIME="${AI_NEXUS_RUNTIME:-llama.cpp}"
MODELS_DIR="${AI_NEXUS_MODELS:-${HOME}/.local/share/jonuk/ai-nexus/models}"
mkdir -p "$MODELS_DIR"

if [ ! -d "${HOME}/.local/share/jonuk/ai-nexus/models" ]; then
  echo "[bootstrap] no model cache created; use fetch-model after policy approved"
fi
echo "[bootstrap] runtime=${RUNTIME} models_dir=${MODELS_DIR}"
