#!/usr/bin/env python3
from pathlib import Path

FILES = [
    Path("README.md"),
    Path("LICENSE"),
    Path("docs/spec_matrix.md"),
    Path("livecd/packages.x86_64"),
    Path("livecd/profiledef.sh"),
    Path("packages/base.lst"),
    Path("packages/hwe.lst"),
    Path("packages/desktop.lst"),
    Path("packages/compat.lst"),
    Path("packages/ai.lst"),
]

for path in FILES:
    print(path)
    print(path.exists())
    print()
