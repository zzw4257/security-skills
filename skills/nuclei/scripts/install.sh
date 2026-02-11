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
# Use ProjectDiscovery's official installer
if curl -fsSL https://projectdiscovery.io/install-nuclei.sh | bash; then
  echo "✅ Installation successful!"
  nuclei -version
  echo "🔄 Updating templates..."
  nuclei -update-templates
else
  echo "❌ Installation failed. Please install manually or use Docker."
  exit 1
fi
