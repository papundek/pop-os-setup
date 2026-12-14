#!/bin/bash
# Stop the script if any command fails
set -e

# Always run from the folder this script lives in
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
cp --backup=numbered dotfiles/zshrc "$HOME/.zshrc"
echo "✓ zshrc installed"
mkdir -p "$HOME/.config"
cp dotfiles/starship.toml "$HOME/.config/starship.toml"
echo "✓ starship config installed"
mkdir -p "$HOME/.config/kitty"
cp dotfiles/kitty/*.conf "$HOME/.config/kitty/"
echo

# 4. Install Nerd Fonts from packages/fonts.txt
FONT_DIR="$HOME/.local/share/fonts/NerdFonts"
BASE_URL="https://github.com/ryanoasis/nerd-fonts/releases/latest/download"
mkdir -p "$FONT_DIR"
echo "→ Installing Nerd Fonts..."
# Skip if lots of font files are already there (run FORCE_FONTS=1 ./bootstrap.sh to override)
if [ "${FORCE_FONTS:-0}" != "1" ] && [ "$(ls "$FONT_DIR" | wc -l)" -gt 100 ]; then
  echo "✓ Fonts already installed, skipping"
else
  while read -r font; do
    echo "  - $font"
    if curl -fsSL -o "/tmp/$font.zip" "$BASE_URL/$font.zip"; then
      unzip -o -q "/tmp/$font.zip" -d "$FONT_DIR" || echo "  ! Could not unzip $font"
      rm -f "/tmp/$font.zip"
    else
      echo "  ! Could not download $font (skipping)"
    fi
  done < <(grep -vE '^\s*#|^\s*$' packages/fonts.txt)
  fc-cache -f
  echo "✓ Fonts installed"
fi
echo

# 5. Install the Rust toolchain
echo "→ Installing Rust (stable)..."
rustup default stable
echo "✓ Rust installed"
echo

echo "→ Installing Proton VPN..."
bash scripts/install-proton-vpn.sh
echo
echo "→ Installing Proton Pass and Proton Mail..."
bash scripts/install-proton-deb.sh proton-pass https://proton.me/download/PassDesktop/linux/x64/version.json
bash scripts/install-proton-deb.sh proton-mail https://proton.me/download/mail/linux/version.json
echo
echo "→ Removing unwanted packages..."
grep -vE "^\s*#|^\s*$" packages/remove.txt | xargs sudo apt remove -y || true
echo
echo "→ Installing Claude Desktop..."
bash scripts/install-claude-desktop.sh
echo
echo "→ Installing Claude Desktop..."
bash scripts/install-claude-desktop.sh
echo
echo "→ Installing Claude Desktop..."
bash scripts/install-claude-desktop.sh
echo
echo "→ Bootstrap finished successfully"
echo
