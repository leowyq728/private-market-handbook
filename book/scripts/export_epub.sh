#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="$ROOT_DIR/dist"

mkdir -p "$OUT_DIR"

pandoc \
  "$ROOT_DIR"/README.md \
  "$ROOT_DIR"/outline.md \
  "$ROOT_DIR"/chapters/*.md \
  -o "$OUT_DIR/private-market-handbook.epub"
