#!/bin/bash
# Usage: find-sqlite-files.sh <data-container>
DATA_CONTAINER="$1"

if [ -z "$DATA_CONTAINER" ]; then
  echo "Usage: $0 <data-container>" >&2
  exit 1
fi

find "$DATA_CONTAINER/Documents" -name "*.sqlite" 2>/dev/null
find "$DATA_CONTAINER/Library/Application Support" -name "*.sqlite" 2>/dev/null
