#!/bin/bash
# Usage: find-data-container.sh <sim-uuid> <bundle-id>
SIM_UUID="$1"
BUNDLE_ID="$2"

if [ -z "$SIM_UUID" ] || [ -z "$BUNDLE_ID" ]; then
  echo "Usage: $0 <sim-uuid> <bundle-id>" >&2
  exit 1
fi

find ~/Library/Developer/CoreSimulator/Devices/"$SIM_UUID"/data/Containers/Data/Application \
  -name ".com.apple.mobile_container_manager.metadata.plist" 2>/dev/null \
  | xargs grep -rl "$BUNDLE_ID" 2>/dev/null \
  | head -1 \
  | sed 's|/.com.apple.mobile_container_manager.metadata.plist||'
