#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
src=skills
dst=plugins/officecli/skills
if [[ "${1:-}" == "--check" ]]; then
  diff -r "$src" "$dst"
  cmp LICENSE plugins/officecli/LICENSE
  cmp NOTICE plugins/officecli/NOTICE
  exit 0
fi
rm -rf "$dst"
mkdir -p "$dst"
cp -a "$src"/. "$dst"/
cp LICENSE NOTICE plugins/officecli/
