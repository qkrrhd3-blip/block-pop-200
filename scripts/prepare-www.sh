#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
WWW_DIR="$ROOT_DIR/www"

rm -rf "$WWW_DIR"
mkdir -p "$WWW_DIR/assets"

cp "$ROOT_DIR/index.html" "$WWW_DIR/"
cp "$ROOT_DIR/privacy.html" "$WWW_DIR/"
cp "$ROOT_DIR/manifest.json" "$WWW_DIR/"
cp "$ROOT_DIR/assets/icon_192.png" "$WWW_DIR/assets/"
cp "$ROOT_DIR/assets/"card_*.webp "$WWW_DIR/assets/"

echo "✅ Prepared $WWW_DIR ($(ls "$WWW_DIR/assets/"card_*.webp | wc -l) cards + index/privacy/manifest/icon)"
