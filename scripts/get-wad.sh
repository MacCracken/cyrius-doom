#!/bin/sh
# Download DOOM1.WAD (shareware) for testing
# Source: https://github.com/nneonneo/universal-doom
set -e

WAD_DIR="${1:-wad}"
WAD_FILE="$WAD_DIR/DOOM1.WAD"
WAD_URL="https://raw.githubusercontent.com/nneonneo/universal-doom/main/DOOM1.WAD"

if [ -f "$WAD_FILE" ]; then
    echo "DOOM1.WAD already present ($WAD_FILE)"
    exit 0
fi

mkdir -p "$WAD_DIR"
echo "Downloading DOOM1.WAD (shareware)..."
# To a side file first: a failed or cut-off download must not pass for the WAD on
# the next run. The side file goes when the download fails, on Ctrl-C and on SIGTERM.
# Closing the terminal can leave it, where sh is dash; the next run writes it anew.
trap 'rm -f "$WAD_FILE.part"' EXIT
trap 'exit 130' INT
trap 'exit 143' TERM
curl -fsSLo "$WAD_FILE.part" "$WAD_URL"
mv "$WAD_FILE.part" "$WAD_FILE"
SIZE=$(wc -c < "$WAD_FILE")
echo "DOOM1.WAD: $SIZE bytes -> $WAD_FILE"
