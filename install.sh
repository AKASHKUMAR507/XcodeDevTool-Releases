#!/usr/bin/env bash
set -euo pipefail

ZIP_URL="https://github.com/AKASHKUMAR507/XcodeDevTool-Releases/releases/latest/download/XcodeDevTool.zip"
TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

echo "-> Downloading XcodeDevTool for macOS..."
curl -fL --progress-bar "$ZIP_URL" -o "$TMP_DIR/XcodeDevTool.zip"

echo "-> Installing to /Applications/XcodeDevTool.app..."
rm -rf /Applications/XcodeDevTool.app
ditto -xk "$TMP_DIR/XcodeDevTool.zip" /Applications
xattr -cr /Applications/XcodeDevTool.app 2>/dev/null || true

echo "Done! Opening XcodeDevTool..."
open -a XcodeDevTool
