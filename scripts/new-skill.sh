#!/usr/bin/env bash
# =============================================================================
# new-skill.sh — Scaffold a new skill from the template
#
# Usage:
#   ./scripts/new-skill.sh <skill-id> [--name "Display Name"] [--category <cat>]
#
# Example:
#   ./scripts/new-skill.sh nuclei --name "Nuclei Scanner" --category dast
# =============================================================================
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TEMPLATE_DIR="$REPO_ROOT/skills/_template"

# --- Parse arguments ---
SKILL_ID=""
SKILL_NAME=""
SKILL_CATEGORY="agent-security"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --name)     SKILL_NAME="$2"; shift 2 ;;
    --category) SKILL_CATEGORY="$2"; shift 2 ;;
    -h|--help)
      echo "Usage: $0 <skill-id> [--name \"Display Name\"] [--category <cat>]"
      echo ""
      echo "Categories:"
      echo "  prompt-injection, agent-security, mcp-security, backdoor-security,"
      echo "  supply-chain, watermark, content-safety, vuln-detection, auto-patch,"
      echo "  serving-security, sast, dast, sca-sbom, secrets, iac-security,"
      echo "  container-k8s, runtime-security, waf, network-recon, pentest, firmware"
      exit 0 ;;
    *)
      if [[ -z "$SKILL_ID" ]]; then
        SKILL_ID="$1"
      else
        echo "Unknown argument: $1"
        exit 1
      fi
      shift ;;
  esac
done

if [[ -z "$SKILL_ID" ]]; then
  echo "Error: skill-id is required"
  echo "Usage: $0 <skill-id> [--name \"Display Name\"] [--category <cat>]"
  exit 1
fi

# Validate skill-id format
if [[ ! "$SKILL_ID" =~ ^[a-z][a-z0-9-]*$ ]]; then
  echo "Error: skill-id must match ^[a-z][a-z0-9-]*$ (lowercase, kebab-case)"
  exit 1
fi

# Default name from skill-id
if [[ -z "$SKILL_NAME" ]]; then
  SKILL_NAME="$SKILL_ID"
fi

TARGET="$REPO_ROOT/skills/$SKILL_ID"

if [[ -d "$TARGET" ]]; then
  echo "Error: Directory already exists: $TARGET"
  exit 1
fi

echo "🆕 Creating skill: $SKILL_ID"
echo "   Name:     $SKILL_NAME"
echo "   Category: $SKILL_CATEGORY"
echo "   Path:     $TARGET"

# Copy template
cp -r "$TEMPLATE_DIR" "$TARGET"

# Replace placeholders in SKILL.md
sed -i "s/name: \"Template Skill\"/name: \"$SKILL_NAME\"/" "$TARGET/SKILL.md"
sed -i "s/category: \"agent-security\"/category: \"$SKILL_CATEGORY\"/" "$TARGET/SKILL.md"
sed -i "s/description: \"A template showing the canonical skill structure\"/description: \"TODO: Add description for $SKILL_NAME\"/" "$TARGET/SKILL.md"

# Replace placeholders in metadata.json
TODAY=$(date +%Y-%m-%d)
python3 -c "
import json
with open('$TARGET/metadata.json') as f:
    meta = json.load(f)
meta['id'] = '$SKILL_ID'
meta['name'] = '$SKILL_NAME'
meta['category'] = '$SKILL_CATEGORY'
meta['description'] = 'TODO: Add description for $SKILL_NAME'
meta['created_at'] = '$TODAY'
meta['updated_at'] = '$TODAY'
meta['tags'] = ['$SKILL_CATEGORY', 'security']
with open('$TARGET/metadata.json', 'w') as f:
    json.dump(meta, f, indent=2)
"

# Replace placeholders in README
sed -i "s/# Template Skill/# $SKILL_NAME/" "$TARGET/README.md"

# Create optional directories
mkdir -p "$TARGET/scripts" "$TARGET/examples" "$TARGET/resources" "$TARGET/prompts"

echo ""
echo "✅ Skill scaffolded at: $TARGET"
echo ""
echo "Next steps:"
echo "  1. Edit skills/$SKILL_ID/SKILL.md — fill in the real content"
echo "  2. Edit skills/$SKILL_ID/metadata.json — update upstream, deps, etc."
echo "  3. Run: ./scripts/validate-skill.sh skills/$SKILL_ID"
echo "  4. Run: ./scripts/update-catalog.sh"
