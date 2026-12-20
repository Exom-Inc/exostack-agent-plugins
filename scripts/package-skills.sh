#!/usr/bin/env bash
# Builds one zip per skill in dist/, for an upload in claude.ai or Claude Desktop (Customize > Skills > Upload a skill)
# when the plugin itself is not installed. The zip holds the skill's folder (SKILL.md at its root + references/).
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p dist
for dir in plugins/exostack/skills/*/; do
  name="$(basename "$dir")"
  rm -f "dist/$name.zip"
  (cd plugins/exostack/skills && zip -qr "../../../dist/$name.zip" "$name" -x '*.DS_Store')
  echo "dist/$name.zip"
done
