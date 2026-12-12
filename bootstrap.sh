#!/bin/bash

# Stop the script if any command fails
set -e

# This is the main setup script.
# It will grow step by step as we add more features.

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

echo "→ Bootstrap finished successfully"
echo
