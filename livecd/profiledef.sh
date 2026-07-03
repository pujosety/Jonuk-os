#!/usr/bin/env bash
# LiveCD profile definition for Jonuk OS ISO naming and metadata.

# /etc/os-release or squashfs metadata should still include:
# PRETTY_NAME="Jonuk OS"
# VERSION_ID=0.1.0
# ID=jonukos

ISO_NAME="JonukOS-0.1.0-amd64"
ISO_PUBLISHER="Jonuk OS"
ISO_VOLUME_NAME="JONUK_OS_0.1.0"

# Optional UUID styling
export ISO_VOLUME_ID="${ISO_NAME}"
export ISO_PUBLISHER_URL="https://jonuk-os.dev"