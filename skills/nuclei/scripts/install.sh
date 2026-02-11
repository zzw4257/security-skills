#!/usr/bin/env bash
# =============================================================================
# install-nuclei.sh — Automated installer for the Nuclei vulnerability scanner
# =============================================================================

set -e

echo "🔍 Checking for existing installation..."
if command -v nuclei &>/dev/null; then
  echo "✅ Nuclei is already installed at $(command -v nuclei)"
  nuclei -version
  exit 0
fi

echo "⬇️  Downloading latest Nuclei binary..."
echo "⬇️  Downloading latest Nuclei release from GitHub..."
ARCH=$(uname -m)
OS=$(uname -s | tr '[:upper:]' '[:lower:]')

if [[ "$ARCH" == "x86_64" ]]; then
  ARCH="amd64"
elif [[ "$ARCH" == "aarch64" ]]; then
  ARCH="arm64"
fi

URL=$(curl -s https://api.github.com/repos/projectdiscovery/nuclei/releases/latest \
  | grep "browser_download_url" \
  | grep "${OS}_${ARCH}.zip" \
  | cut -d '"' -f 4 \
  | head -n 1)

if [[ -n "$URL" ]]; then
  echo "Downloading $URL..."
  TMP_DIR=$(mktemp -d)
  curl -L -o "$TMP_DIR/nuclei.zip" "$URL"
  unzip -o "$TMP_DIR/nuclei.zip" -d "$TMP_DIR"
  chmod +x "$TMP_DIR/nuclei"
  
  if sudo mv "$TMP_DIR/nuclei" /usr/local/bin/; then
    echo "✅ Installed to /usr/local/bin/nuclei"
  else
    echo "⚠️ Could not move to /usr/local/bin, installing to current directory."
    mv "$TMP_DIR/nuclei" ./nuclei
  fi
  
  rm -rf "$TMP_DIR"
  echo "✅ Installation successful!"
  nuclei -version || ./nuclei -version
else
  echo "❌ Could not find a release for ${OS}_${ARCH}. Please install manually."
  exit 1
fi

echo "🔄 Updating templates..."
if command -v nuclei &>/dev/null; then
  nuclei -update-templates
elif [[ -f "./nuclei" ]]; then
  ./nuclei -update-templates
fi
