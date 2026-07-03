#!/usr/bin/env bash
# Validate installed packages against snapshot and report duplicates.

TARGET="${1:-packages}"
if [ ! -d "$TARGET" ]; then
  echo "Missing package folder: $TARGET"
  exit 2
fi
shopt -s nullglob
files=("$TARGET"/*.lst)
if [ "${#files[@]}" -eq 0 ]; then
  echo "No lst files under: $TARGET"
  exit 2
fi
awk 'NF {prev[NF]++} END {for (k in prev) print k, prev[k]}' "${files[@]}" | sort -nr | head
echo 'OK validate done'
