#!/bin/bash
# Stop the script if any command fails
set -e

# Proton's official repository package (version and checksum from Proton's install guide)
VERSION="1.0.10"
DEB="protonvpn-stable-release_${VERSION}_all.deb"
SHA256="c8a9fffb4ebdd63db08ce7f11c9b0ac394064ae6a210feb9ab63a0f7d8d060a7"
URL="https://repo.protonvpn.com/debian/dists/stable/main/binary-all/${DEB}"

# Skip if Proton VPN is already installed
if dpkg -s proton-vpn-gnome-desktop > /dev/null 2>&1; then
  echo "✓ Proton VPN already installed, skipping"
  exit 0
fi

cd /tmp
wget -q "$URL"
# Check the download is the genuine file; the script stops here if it isn't
echo "${SHA256}  ${DEB}" | sha256sum --check -
sudo dpkg -i "./${DEB}"
sudo apt update
sudo apt install -y proton-vpn-gnome-desktop
rm -f "/tmp/${DEB}"
echo "✓ Proton VPN installed"
