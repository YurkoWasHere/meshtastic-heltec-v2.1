#!/usr/bin/env bash
# Usage: add-ota.sh <release-dir>
# Adds the OTA loader that device-install.sh needs, as upstream's CI does.
set -euo pipefail
cd "$1"
ota=mt-esp32-ota.bin
curl -fsSL --retry 3 -o "$ota" \
  "https://github.com/meshtastic/esp32-unified-ota/releases/latest/download/$ota"
size=$(stat -c%s "$ota")
manifest=$(ls firmware-*.mt.json)
max=$(( $(jq -r '.part[] | select(.subtype == "ota_1") | .size' "$manifest") ))
if (( size > max )); then
  echo "::error::$ota ($size bytes) does not fit its partition ($max bytes)"
  exit 1
fi
md5=$(md5sum "$ota" | cut -d' ' -f1)
jq --arg n "$ota" --arg m "$md5" --argjson b "$size" \
  '.files += [{name: $n, md5: $m, bytes: $b, part_name: "app1"}]' "$manifest" > tmp.json
mv tmp.json "$manifest"
