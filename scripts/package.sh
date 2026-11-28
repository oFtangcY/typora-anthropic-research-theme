#!/usr/bin/env bash
# Build the release archive: stylesheet, font folder, and docs.
set -euo pipefail

cd "$(dirname "$0")/.."

version=$(grep -m1 -o 'Version: [0-9][0-9.]*' anthropic-research.css | awk '{print $2}')
[ -n "$version" ] || { echo "error: no version found in anthropic-research.css" >&2; exit 1; }

out="dist/anthropic-research-${version}.zip"
mkdir -p dist
rm -f "$out"

# The proprietary Latin OTFs are never redistributed, even if present locally.
zip -r -q "$out" \
  anthropic-research.css \
  anthropic-research-fonts \
  README.md README.zh.md CHANGELOG.md LICENSE \
  -x '*.DS_Store' 'anthropic-research-fonts/*.otf'

echo "built: $out"