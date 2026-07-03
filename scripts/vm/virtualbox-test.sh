#!/usr/bin/env bash
set -euo pipefail

ISO="${1:-artifacts/Jonuk-OS-latest-amd64.iso}"
if [ ! -f "$ISO" ]; then
  echo "Missing ISO: $ISO"
  exit 1
fi

NAME="jonuk-os-test"
MEM=8192
CPUS=4
DISK="${HOME}/.local/share/jonuk/vm/${NAME}.vdi"
mkdir -p "$(dirname "$DISK")"

if [ ! -f "$DISK" ]; then
  VBoxManage createhd --filename "$DISK" --size 65536 --format VDI
  VBoxManage createvm --name "$NAME" --register
  VBoxManage modifyvm "$NAME" --memory "$MEM" --cpus "$CPUS" --ostype Ubuntu_64
  VBoxManage storagectl "$NAME" --name "SATA" --add sata --controller IntelAHCI
  VBoxManage storageattach "$NAME" --storagectl "SATA" --port 0 --device 0 \
    --type hdd --medium "$DISK"
  VBoxManage storagectl "$NAME" --name "IDE" --add ide
  VBoxManage storageattach "$NAME" --storagectl "IDE" --port 0 --device 0 \
    --type dvddrive --medium "$ISO"
  VBoxManage modifyvm "$NAME" --boot1 dvd --boot2 disk --boot3 none --boot4 none
fi

VBoxManage startvm "$NAME" --type gui
