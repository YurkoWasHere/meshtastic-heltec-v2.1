#!/usr/bin/env bash
# Usage: apply-patches.sh <firmware-dir>
# Applies patches/*.patch in order. Skips any already upstream; fails on conflict.
set -euo pipefail
shopt -s nullglob
patches=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../patches" && pwd)
cd "$1"
for p in "$patches"/*.patch; do
  name=$(basename "$p")
  if git apply --check "$p" 2>/dev/null; then
    git apply "$p"
    echo "applied: $name"
  elif git apply --reverse --check "$p" 2>/dev/null; then
    echo "::notice::$name is already in upstream and can be deleted"
  else
    echo "::error::$name no longer applies to upstream"
    git apply --check "$p" || true
    exit 1
  fi
done
