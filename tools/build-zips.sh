#!/usr/bin/env bash
# Builds the download zips into dist/: the whole plugin, and one zip per skill.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf dist && mkdir -p dist/pack/one-by-one
cp -r .claude-plugin skills README.md START-HERE.md SETUP-PROMPT.md LICENSE dist/pack/
find dist/pack -name __pycache__ -type d -prune -exec rm -rf {} +
find dist/pack -name .DS_Store -delete
(cd dist/pack/skills && for d in */; do zip -qr "../one-by-one/${d%/}.zip" "$d"; done)
(cd dist/pack && zip -qr ../onsite-seo-skills.zip .)
echo "dist/onsite-seo-skills.zip ($(ls dist/pack/skills | wc -l | tr -d ' ') skills) and dist/pack/one-by-one/"
