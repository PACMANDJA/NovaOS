#!/usr/bin/env bash
set -euo pipefail

# Compatibility wrapper: single-ISO flow now lives in build_iso.sh
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
exec "$ROOT_DIR/scripts/build_iso.sh"
