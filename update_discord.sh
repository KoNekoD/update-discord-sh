#!/bin/bash

set -e

# Destination folder
INSTALL_DIR=~/Documents/Progs/Discord

# Temporary archive
TMP_FILE=$(mktemp)

# Download the archive
curl -L "https://discord.com/api/download/stable?platform=linux&format=tar.gz" -o "$TMP_FILE"

# Delete the old directory, if it exists
rm -rf "$INSTALL_DIR"

# Unpack into a temporary folder
mkdir -p "$INSTALL_DIR"
tar -xzf "$TMP_FILE" -C "$INSTALL_DIR" --strip-components=1

# Delete temporary archive
rm "$TMP_FILE"

echo "✅ Discord is installed in $INSTALL_DIR"

