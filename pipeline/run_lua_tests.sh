#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

LUA_BIN="${LUA_BIN:-}"
if [[ -z "$LUA_BIN" ]]; then
  if command -v lua >/dev/null 2>&1; then
    LUA_BIN="lua"
  elif command -v luajit >/dev/null 2>&1; then
    LUA_BIN="luajit"
  else
    echo "ERROR: Neither 'lua' nor 'luajit' found in PATH (set LUA_BIN to override)." >&2
    exit 127
  fi
fi

TEST_DIR="lua/tests"
mapfile -t test_files < <(find "$TEST_DIR" -maxdepth 1 -type f -name 'test_*.lua' | sort)
if ((${#test_files[@]} == 0)); then
  echo "No Lua test files found under ./$TEST_DIR (pattern test_*.lua)" >&2
  exit 1
fi

echo "Running Lua tests with: $LUA_BIN"

failed=0
passed=0

for test_file in "${test_files[@]}"; do
  echo "==> $test_file"
  if "$LUA_BIN" "$test_file"; then
    echo "OK  $test_file"
    passed=$((passed + 1))
  else
    echo "FAIL $test_file" >&2
    failed=$((failed + 1))
  fi
  echo
done

echo "Summary: Passed files: $passed, Failed files: $failed, Total files: ${#test_files[@]}"
if ((failed > 0)); then
  exit 1
fi
