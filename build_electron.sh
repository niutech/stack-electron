#!/usr/bin/env bash
set -e
export PATH="/home/jules/.pyenv/shims:/home/jules/depot_tools:$PATH"
echo "=== Starting compilation of Electron ==="
ninja -C /home/jules/src/out/Release electron
echo "=== Compilation finished successfully! ==="
