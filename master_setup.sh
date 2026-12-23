#!/usr/bin/env bash
set -e

echo "=== 1. Cloning depot_tools ==="
if [ ! -d "/home/jules/depot_tools" ]; then
    git clone https://chromium.googlesource.com/chromium/tools/depot_tools.git /home/jules/depot_tools
fi

export PATH="/home/jules/depot_tools:$PATH"

echo "=== 2. Configuring gclient ==="
cd /home/jules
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

echo "=== 3. Symlinking /app to src/electron ==="
mkdir -p src
if [ ! -L "src/electron" ]; then
    ln -s /app src/electron
fi

echo "=== 4. Running gclient sync ==="
gclient sync --jobs 16 --no-history

echo "=== 5. Installing gperf ==="
sudo apt-get update && sudo apt-get install -y gperf

echo "=== 6. Setting up pyenv python 3.10.20 ==="
export PATH="/home/jules/.pyenv/shims:$PATH"
pyenv global 3.10.20

echo "=== Master setup complete! ==="
