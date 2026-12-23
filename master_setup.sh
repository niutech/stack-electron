#!/usr/bin/env bash
set -e

echo "=== 1. Cloning depot_tools ==="
if [ ! -d "$HOME/depot_tools" ]; then
    git clone https://chromium.googlesource.com/chromium/tools/depot_tools.git $HOME/depot_tools
fi

export PATH="$HOME/depot_tools:$PATH"

echo "=== 2. Configuring gclient ==="
if [ ! -f ".gclient" ]; then
    gclient config --name "src/electron" --unmanaged https://github.com/electron/electron
    python3 -c '
with open(".gclient", "r") as f:
    content = f.read()
content = content.replace("\"custom_vars\": {},", "\"custom_vars\": {\n      \"checkout_traffic_annotation_tools\": False\n    },")
with open(".gclient", "w") as f:
    f.write(content)
'
fi

echo "=== 3. Running gclient sync ==="
gclient sync --jobs 16 --no-history

echo "=== 4. Installing gperf ==="
sudo apt-get update && sudo apt-get install -y gperf

echo "=== 5. Setting up pyenv python 3.10.20 ==="
export PATH="$PWD/.pyenv/shims:$PATH"
pyenv global 3.10.20

echo "=== Master setup complete! ==="
