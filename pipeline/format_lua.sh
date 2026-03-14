#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

STYLUA_BIN="${STYLUA_BIN:-}"
if [[ -z "$STYLUA_BIN" ]]; then
  if command -v stylua >/dev/null 2>&1; then
    STYLUA_BIN="stylua"
  else
    echo "ERROR: 'stylua' not found in PATH (set STYLUA_BIN to override)." >&2
    exit 127
  fi
fi

${STYLUA_BIN} --config-path "${ROOT_DIR}/.stylua.toml" lua/
