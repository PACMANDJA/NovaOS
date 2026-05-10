#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT_DIR="$ROOT_DIR/out"
WORK_DIR="$ROOT_DIR/.build"

mkdir -p "$OUT_DIR" "$WORK_DIR"

python3 "$ROOT_DIR/scripts/generate_assets.py"

# Build Electron apps first so artifacts can be embedded into chroot include tree.
( cd "$ROOT_DIR/novabrowse" && npm ci && npm run build )
( cd "$ROOT_DIR/desktop-shell" && npm ci && npm run build )

# Stage app artifacts into live filesystem include dir.
mkdir -p "$ROOT_DIR/config/includes.chroot/opt/novos"
rsync -a --delete "$ROOT_DIR/desktop-shell/dist/" "$ROOT_DIR/config/includes.chroot/opt/novos/desktop-shell/"
rsync -a --delete "$ROOT_DIR/novabrowse/dist/" "$ROOT_DIR/config/includes.chroot/opt/novos/novabrowse/"
rsync -a "$ROOT_DIR/apps/" "$ROOT_DIR/config/includes.chroot/opt/novos/apps/"

cd "$WORK_DIR"
rm -rf config auto
cp -a "$ROOT_DIR/config" ./config

lb config --mode debian --distribution bookworm --architectures amd64 \
  --binary-images iso-hybrid --bootappend-live "boot=live components splash"

lb build

cp -f live-image-amd64.hybrid.iso "$OUT_DIR/NovaOS.iso"
echo "ISO created at: $OUT_DIR/NovaOS.iso"
