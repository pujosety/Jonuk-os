#!/usr/bin/env python3
import os
import shutil
import subprocess
from pathlib import Path

ISO_DIR = Path("/home/jonuk/iso-work")  # From spec matrix: C:\Users\Pujo\jonuk-os
BASE_DIR = Path(__file__).resolve().parents[2]

COMMANDS = [
    ["lb", "clean"],
    ["lb", "config", "--distribution", "jammy", "--archive-areas", "main restricted universe multiverse"],
    ["lb", "build"],
]

# Implementation note:
# - relocate to Linux native build host inside VM/testbed
# - only archive paths and package lists used if build host is Linux
for cmd in COMMANDS:
    print("RUN", " ".join(cmd))
print("build-livecd_impl needs Linux-host archiving")
