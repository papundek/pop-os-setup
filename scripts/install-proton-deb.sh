#!/bin/bash
# Usage: install-proton-deb.sh <package-name> <version.json URL>
set -e

PACKAGE="$1"
JSON_URL="$2"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

# Download Proton's list of releases
curl -fsSL -o "$TMP/version.json" "$JSON_URL"

# Find the newest stable .deb: prints "version url checksum"
PARSED="$(python3 -c '
import json, sys
data = json.load(open(sys.argv[1]))
for release in data["Releases"]:
    if release.get("CategoryName") != "Stable":
        continue
    for f in release["File"]:
        if f["Url"].endswith(".deb"):
            print(release["Version"], f["Url"], f["Sha512CheckSum"])
            sys.exit(0)
sys.exit(1)
' "$TMP/version.json")" || { echo "! Could not read the release list for $PACKAGE"; exit 1; }
read -r VERSION URL SHA <<< "$PARSED"

# Skip if this version is already installed
INSTALLED="$(dpkg-query -W -f='${Version}' "$PACKAGE" 2>/dev/null || true)"
if [ -n "$INSTALLED" ] && [[ "$INSTALLED" == "$VERSION"* ]]; then
  echo "✓ $PACKAGE $INSTALLED already installed, skipping"
  exit 0
fi

# Download, verify, install
FILE="$TMP/$(basename "$URL")"
curl -fsSL -o "$FILE" "$URL"
echo "$SHA  $FILE" | sha512sum --check -
sudo apt install -y "$FILE"
echo "✓ $PACKAGE $VERSION installed"
