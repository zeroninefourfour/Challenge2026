#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GODOT_BIN="${GODOT_BIN:-godot}"
OUTPUT_PATH="${1:-export/Challenge2026_linux.arm64}"

if ! command -v "$GODOT_BIN" >/dev/null 2>&1; then
    echo "[ERROR] Godot executable not found: $GODOT_BIN" >&2
    exit 1
fi

cd "$PROJECT_ROOT"
mkdir -p "$(dirname "$OUTPUT_PATH")"

"$GODOT_BIN" --headless --path "$PROJECT_ROOT" --import
"$GODOT_BIN" --headless --path "$PROJECT_ROOT" \
    --export-release "Linux ARM64" "$OUTPUT_PATH"
