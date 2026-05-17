#!/bin/bash
# Usage: copy-sqlite.sh <src1> [src2 ...]
for src in "$@"; do
  filename=$(basename "$src")
  if cp "$src" ~/Downloads/"$filename"; then
    echo "Copied: ~/Downloads/$filename"
  else
    echo "ERROR: failed to copy $src" >&2
    exit 1
  fi
done
