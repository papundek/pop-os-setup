#!/bin/bash

# This is the main setup script.
# Right now it only does very basic things.
# We will expand it step by step.

echo "======================================"
echo "  Pop!_OS Setup - Starting bootstrap"
echo "======================================"
echo

# Update the system first
echo "→ Updating system packages..."
sudo apt update
sudo apt upgrade -y

echo
echo "→ Bootstrap finished (basic version)"
echo "  We will add more steps later."
echo
