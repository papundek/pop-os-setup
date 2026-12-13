#!/bin/bash
# Stop the script if any command fails
set -e

# Always run from the folder this script lives in,
# so the relative paths below work from anywhere
cd "$(dirname "$0")"

echo "======================================"
echo "  Pop!_OS Setup - Starting bootstrap"
echo "======================================"
echo

# 1. Update the system
echo "→ Updating system packages..."
sudo apt update
sudo apt upgrade -y
echo "✓ System updated"
echo

# 2. Install packages from the list
echo "→ Installing packages from packages/apt.txt..."
grep -vE '^\s*#|^\s*$' packages/apt.txt | xargs sudo apt install -y
echo "✓ Packages installed"
echo

# 3. Install dotfiles (config files)
echo "→ Installing dotfiles..."
# --backup=numbered keeps a copy of any existing file instead of overwriting it
cp --backup=numbered dotfiles/zshrc "$HOME/.zshrc"
echo "✓ zshrc installed"
mkdir -p "$HOME/.config"
cp dotfiles/starship.toml "$HOME/.config/starship.toml"
echo

echo "→ Bootstrap finished successfully"
echo
