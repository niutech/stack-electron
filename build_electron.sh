#!/usr/bin/env bash
set -e
export PATH="$PWD/.pyenv/shims:$HOME/depot_tools:$PATH"
echo "=== Starting compilation of Electron ==="
ninja -C src/out/Release electron
echo "=== Compilation finished successfully! ==="
