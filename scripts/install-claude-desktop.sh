#!/bin/bash
# Installs Claude Desktop (beta) from Anthropic's apt repository
set -e

if dpkg -s claude-desktop > /dev/null 2>&1; then
  echo "✓ Claude Desktop already installed, skipping"
  exit 0
fi

sudo apt install -y curl gnupg
sudo curl -fsSLo /usr/share/keyrings/claude-desktop-archive-keyring.asc https://downloads.claude.ai/claude-desktop/key.asc
echo "deb [signed-by=/usr/share/keyrings/claude-desktop-archive-keyring.asc] https://downloads.claude.ai/claude-desktop/apt/stable stable main" | sudo tee /etc/apt/sources.list.d/claude-desktop.list > /dev/null
sudo apt update
sudo apt install -y claude-desktop
echo "✓ Claude Desktop installed"
