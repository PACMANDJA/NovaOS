#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="$ROOT_DIR/out"
STAGE_DIR="$ROOT_DIR/.project-iso-stage"
ISO_NAME="NovaOS-Installer-ISO.iso"
ISO_PATH="$OUT_DIR/$ISO_NAME"
VOLUME_LABEL="NovaOS Installer ISO"

mkdir -p "$OUT_DIR"
python3 "$ROOT_DIR/scripts/generate_assets.py"
rm -rf "$STAGE_DIR"
mkdir -p "$STAGE_DIR"

# Copy every repository file except README and VCS metadata.
rsync -a \
  --exclude='.git' \
  --exclude='.project-iso-stage' \
  --exclude='README.md' \
  "$ROOT_DIR/" "$STAGE_DIR/"

if command -v xorriso >/dev/null 2>&1; then
  xorriso -as mkisofs -o "$ISO_PATH" -V "$VOLUME_LABEL" "$STAGE_DIR"
elif command -v genisoimage >/dev/null 2>&1; then
  genisoimage -o "$ISO_PATH" -V "$VOLUME_LABEL" "$STAGE_DIR"
else
  echo "Error: install xorriso or genisoimage to build $ISO_PATH" >&2
  exit 1
fi

echo "Created installer payload ISO at: $ISO_PATH"
echo "Volume label: $VOLUME_LABEL"
