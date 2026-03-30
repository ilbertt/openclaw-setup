#!/bin/bash

set -euo pipefail

UPGRADE_DONE_FILE="/etc/openclaw-setup-upgraded"

if [ ! -f "$UPGRADE_DONE_FILE" ]; then
    sudo apt update
    sudo apt upgrade -y
    sudo touch "$UPGRADE_DONE_FILE"
    # Sleep to allow the streaming output to finish
    sleep 5
    sudo reboot
    exit 0
fi

# Install Node.js
sudo apt install unzip -y
curl -fsSL https://fnm.vercel.app/install | bash
export PATH="/home/ubuntu/.local/share/fnm:$PATH"
eval "$(fnm env --shell bash)"
fnm install 24
fnm default 24

# Finally install OpenClaw (command copied from https://docs.openclaw.ai/install/installer)
curl -fsSL --proto '=https' --tlsv1.2 https://openclaw.ai/install.sh | bash -s -- --no-prompt --no-onboard
