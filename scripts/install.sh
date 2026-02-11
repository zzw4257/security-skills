#!/usr/bin/env bash
# =============================================================================
# install.sh — Install security-skills to a target tool or globally
#
# Usage:
#   ./scripts/install.sh [OPTIONS]
#
# Options:
#   --target <tool>    Target tool: claude-code | codex | antigravity | opencode | global
#   --skills <ids>     Comma-separated skill IDs to install (default: all)
#   --dir <path>       Custom install directory (overrides target default)
#   --list             List all available skills
#   --dry-run          Show what would be installed without doing it
#   -h, --help         Show help
#
# Examples:
#   ./scripts/install.sh --target claude-code
#   ./scripts/install.sh --target global --skills nuclei,trivy,semgrep
#   curl -fsSL https://raw.githubusercontent.com/YOU/security-skills/main/scripts/install.sh | bash -s -- --target claude-code
# =============================================================================
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." 2>/dev/null && pwd)" || REPO_ROOT=""
TARGET=""
SKILLS_FILTER=""
CUSTOM_DIR=""
DRY_RUN=false
LIST_ONLY=false

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
NC='\033[0m'

banner() {
  echo -e "${BOLD}${CYAN}"
  echo "  ╔═══════════════════════════════════════════╗"
  echo "  ║     🛡️  Security Skills Installer  🛡️      ║"
  echo "  ╚═══════════════════════════════════════════╝"
  echo -e "${NC}"
}

usage() {
  echo "Usage: $0 [OPTIONS]"
  echo ""
  echo "Options:"
  echo "  --target <tool>    claude-code | codex | antigravity | opencode | global"
  echo "  --skills <ids>     Comma-separated skill IDs (default: all)"
  echo "  --dir <path>       Custom install directory"
  echo "  --list             List available skills"
  echo "  --dry-run          Preview only"
  echo "  -h, --help         Show this help"
}

# Parse args
while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)   TARGET="$2"; shift 2 ;;
    --skills)   SKILLS_FILTER="$2"; shift 2 ;;
    --dir)      CUSTOM_DIR="$2"; shift 2 ;;
    --list)     LIST_ONLY=true; shift ;;
    --dry-run)  DRY_RUN=true; shift ;;
    -h|--help)  usage; exit 0 ;;
    *)          echo "Unknown: $1"; usage; exit 1 ;;
  esac
done

# If running from curl pipe, clone the repo first
if [[ -z "$REPO_ROOT" ]] || [[ ! -d "$REPO_ROOT/skills" ]]; then
  echo "📥 Cloning security-skills repository..."
  TMPDIR=$(mktemp -d)
  trap "rm -rf $TMPDIR" EXIT
  git clone --depth 1 https://github.com/YOU/security-skills.git "$TMPDIR/security-skills" 2>/dev/null || {
    echo "Error: Could not clone repository. Please run from the repo directory."
    exit 1
  }
  REPO_ROOT="$TMPDIR/security-skills"
fi

# List skills
list_skills() {
  echo -e "${BOLD}Available Skills:${NC}\n"
  printf "  %-25s %-35s %s\n" "ID" "NAME" "CATEGORY"
  printf "  %-25s %-35s %s\n" "──────────────────" "─────────────────────────────" "──────────────"
  for meta in "$REPO_ROOT"/skills/*/metadata.json; do
    local sid sname scat
    sid=$(python3 -c "import json; print(json.load(open('$meta'))['id'])" 2>/dev/null) || continue
    [[ "$sid" == _* ]] && continue
    sname=$(python3 -c "import json; print(json.load(open('$meta'))['name'])" 2>/dev/null)
    scat=$(python3 -c "import json; print(json.load(open('$meta'))['category'])" 2>/dev/null)
    printf "  %-25s %-35s %s\n" "$sid" "$sname" "$scat"
  done
  echo ""
}

if $LIST_ONLY; then
  banner
  list_skills
  exit 0
fi

# Resolve install directory
resolve_dir() {
  if [[ -n "$CUSTOM_DIR" ]]; then
    echo "$CUSTOM_DIR"
    return
  fi
  case "$TARGET" in
    claude-code)
      # Claude Code uses .claude/ in project or ~/.claude/skills/
      if [[ -d ".claude" ]]; then
        echo ".claude/skills"
      else
        echo "$HOME/.claude/skills"
      fi
      ;;
    codex)
      # Codex uses .codex/ conventions
      if [[ -d ".codex" ]]; then
        echo ".codex/skills"
      else
        echo "$HOME/.codex/skills"
      fi
      ;;
    antigravity)
      # Antigravity uses .agent/ or .gemini/ 
      if [[ -d ".agent" ]]; then
        echo ".agent/skills"
      elif [[ -d ".gemini" ]]; then
        echo ".gemini/skills"
      else
        echo "$HOME/.agent/skills"
      fi
      ;;
    opencode)
      if [[ -d ".opencode" ]]; then
        echo ".opencode/skills"
      else
        echo "$HOME/.opencode/skills"
      fi
      ;;
    global)
      echo "$HOME/.security-skills"
      ;;
    *)
      echo ""
      ;;
  esac
}

if [[ -z "$TARGET" ]]; then
  banner
  echo "Error: --target is required"
  echo ""
  usage
  exit 1
fi

INSTALL_DIR=$(resolve_dir)
if [[ -z "$INSTALL_DIR" ]]; then
  echo "Error: Unknown target '$TARGET'"
  usage
  exit 1
fi

banner
echo -e "  Target:  ${BOLD}$TARGET${NC}"
echo -e "  Dir:     ${BOLD}$INSTALL_DIR${NC}"

# Build skill list
SKILL_DIRS=()
if [[ -n "$SKILLS_FILTER" ]]; then
  IFS=',' read -ra IDS <<< "$SKILLS_FILTER"
  for sid in "${IDS[@]}"; do
    sid=$(echo "$sid" | xargs)  # trim
    local_dir="$REPO_ROOT/skills/$sid"
    if [[ -d "$local_dir" ]]; then
      SKILL_DIRS+=("$local_dir")
    else
      echo -e "  ${YELLOW}⚠ Skill not found: $sid${NC}"
    fi
  done
else
  for d in "$REPO_ROOT"/skills/*/; do
    sid=$(basename "$d")
    [[ "$sid" == _* ]] && continue
    SKILL_DIRS+=("$d")
  done
fi

echo -e "  Skills:  ${BOLD}${#SKILL_DIRS[@]}${NC}"
echo ""

if $DRY_RUN; then
  echo -e "${YELLOW}[DRY RUN] Would install:${NC}"
  for d in "${SKILL_DIRS[@]}"; do
    echo "  → $(basename "$d")/ → $INSTALL_DIR/$(basename "$d")/"
  done
  exit 0
fi

# Install
mkdir -p "$INSTALL_DIR"

INSTALLED=0
for d in "${SKILL_DIRS[@]}"; do
  sid=$(basename "$d")
  dest="$INSTALL_DIR/$sid"

  # Remove old version
  rm -rf "$dest"

  # Copy skill (only essential files for the target)
  mkdir -p "$dest"
  cp "$d/SKILL.md" "$dest/" 2>/dev/null || true
  cp "$d/metadata.json" "$dest/" 2>/dev/null || true
  [[ -d "$d/scripts" ]]   && cp -r "$d/scripts"   "$dest/" 2>/dev/null || true
  [[ -d "$d/examples" ]]  && cp -r "$d/examples"  "$dest/" 2>/dev/null || true
  [[ -d "$d/resources" ]] && cp -r "$d/resources" "$dest/" 2>/dev/null || true
  [[ -d "$d/prompts" ]]   && cp -r "$d/prompts"   "$dest/" 2>/dev/null || true

  echo -e "  ${GREEN}✓${NC} Installed: $sid"
  ((INSTALLED++))
done

echo ""
echo -e "${GREEN}✅ Installed ${INSTALLED} skills to ${INSTALL_DIR}${NC}"
echo ""
echo "To use with $TARGET, the skills are now available at:"
echo "  $INSTALL_DIR/"
