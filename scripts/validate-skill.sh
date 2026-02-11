#!/usr/bin/env bash
# =============================================================================
# validate-skill.sh — Validate a skill directory against SKILL_SPEC.md rules
#
# Usage:
#   ./scripts/validate-skill.sh skills/<skill-id>
#   ./scripts/validate-skill.sh --all          # validate every skill
#
# Exit codes:
#   0 = all checks passed
#   1 = validation failure(s)
# =============================================================================
set -euo pipefail

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'
BOLD='\033[1m'

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SCHEMA="$REPO_ROOT/skills/_schema/skill-metadata.schema.json"
ERRORS=0
WARNINGS=0
CHECKED=0

log_ok()   { echo -e "  ${GREEN}✓${NC} $1"; }
log_fail() { echo -e "  ${RED}✗${NC} $1"; ERRORS=$((ERRORS+1)); }
log_warn() { echo -e "  ${YELLOW}⚠${NC} $1"; WARNINGS=$((WARNINGS+1)); }

validate_skill() {
  local dir="$1"
  local skill_id
  skill_id="$(basename "$dir")"

  echo -e "\n${BOLD}━━━ Validating: ${skill_id} ━━━${NC}"
  CHECKED=$((CHECKED+1))

  # --- Skip template & schema ---
  if [[ "$skill_id" == _* ]]; then
    echo -e "  ${YELLOW}⏭  Skipping internal directory${NC}"
    return
  fi

  # --- Rule 1: Directory name ---
  if [[ "$skill_id" =~ ^[a-z][a-z0-9-]*$ ]]; then
    log_ok "Directory name format valid"
  else
    log_fail "Directory name '$skill_id' must match ^[a-z][a-z0-9-]*$"
  fi

  # --- Rule 2: SKILL.md exists ---
  local skill_md="$dir/SKILL.md"
  if [[ -f "$skill_md" ]]; then
    log_ok "SKILL.md exists"
  else
    log_fail "SKILL.md is missing"
    return
  fi

  # --- Rule 2a: YAML frontmatter ---
  if head -1 "$skill_md" | grep -q '^---$'; then
    log_ok "SKILL.md has YAML frontmatter delimiter"
  else
    log_fail "SKILL.md must start with '---' (YAML frontmatter)"
    return
  fi

  # Extract frontmatter (between first and second ---)
  local fm
  fm=$(sed -n '/^---$/,/^---$/p' "$skill_md" | sed '1d;$d')

  # Check required frontmatter fields
  local required_fields=("name" "description" "version" "category" "tags" "author" "license" "upstream" "difficulty" "platforms")
  for field in "${required_fields[@]}"; do
    if echo "$fm" | grep -qE "^${field}:"; then
      log_ok "Frontmatter field '$field' present"
    else
      log_fail "Frontmatter missing required field: '$field'"
    fi
  done

  # --- Rule 3: metadata.json exists ---
  local meta="$dir/metadata.json"
  if [[ -f "$meta" ]]; then
    log_ok "metadata.json exists"
  else
    log_fail "metadata.json is missing"
    return
  fi

  # Validate JSON syntax
  if python3 -c "import json; json.load(open('$meta'))" 2>/dev/null; then
    log_ok "metadata.json is valid JSON"
  else
    log_fail "metadata.json has invalid JSON syntax"
    return
  fi

  # Check required JSON fields
  local json_required=("id" "name" "version" "category" "tags" "description" "author" "license" "upstream" "difficulty" "platforms" "created_at" "updated_at")
  for field in "${json_required[@]}"; do
    if python3 -c "
import json, sys
d = json.load(open('$meta'))
if '$field' not in d:
    sys.exit(1)
if isinstance(d['$field'], str) and not d['$field'].strip():
    sys.exit(1)
" 2>/dev/null; then
      log_ok "metadata.json field '$field' present"
    else
      log_fail "metadata.json missing or empty field: '$field'"
    fi
  done

  # --- Rule 4: Consistency check ---
  local meta_id meta_name meta_version meta_category
  meta_id=$(python3 -c "import json; print(json.load(open('$meta')).get('id',''))" 2>/dev/null)
  if [[ "$meta_id" == "$skill_id" ]]; then
    log_ok "metadata.json 'id' matches directory name"
  else
    log_fail "metadata.json 'id' ($meta_id) does not match directory name ($skill_id)"
  fi

  # --- Rule 5: Required sections in SKILL.md body ---
  local required_sections=("## Overview" "## Prerequisites" "## Installation" "## Usage")
  local body
  body=$(sed '1,/^---$/d' "$skill_md" | sed '1,/^---$/d')
  for section in "${required_sections[@]}"; do
    if echo "$body" | grep -qF "$section"; then
      log_ok "Section '${section}' found"
    else
      log_fail "Required section '${section}' missing in SKILL.md"
    fi
  done

  # --- Rule 8: Difficulty 1-5 ---
  local diff
  diff=$(python3 -c "import json; print(json.load(open('$meta')).get('difficulty', 0))" 2>/dev/null)
  if [[ "$diff" -ge 1 && "$diff" -le 5 ]]; then
    log_ok "Difficulty ($diff) in valid range 1-5"
  else
    log_fail "Difficulty ($diff) must be between 1 and 5"
  fi

  # --- Rule 10: Version format ---
  meta_version=$(python3 -c "import json; print(json.load(open('$meta')).get('version',''))" 2>/dev/null)
  if [[ "$meta_version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    log_ok "Version ($meta_version) follows semver"
  else
    log_fail "Version ($meta_version) does not follow semver (x.y.z)"
  fi

  # --- Optional checks ---
  [[ -f "$dir/README.md" ]] && log_ok "README.md present" || log_warn "README.md recommended but missing"
  [[ -d "$dir/scripts" ]]   && log_ok "scripts/ directory present" || log_warn "scripts/ directory not found (optional)"
  [[ -d "$dir/examples" ]]  && log_ok "examples/ directory present" || log_warn "examples/ directory not found (optional)"
}

# --- Main ---
if [[ "${1:-}" == "--all" ]]; then
  echo -e "${BOLD}🔍 Validating all skills in $REPO_ROOT/skills/${NC}"
  for d in "$REPO_ROOT"/skills/*/; do
    [[ -d "$d" ]] && validate_skill "$d"
  done
elif [[ -d "${1:-}" ]]; then
  validate_skill "$1"
else
  echo "Usage: $0 skills/<skill-id> | --all"
  exit 1
fi

echo -e "\n${BOLD}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "  Checked: ${CHECKED}  |  ${GREEN}Passed${NC}  |  ${RED}Errors: ${ERRORS}${NC}  |  ${YELLOW}Warnings: ${WARNINGS}${NC}"

if [[ $ERRORS -gt 0 ]]; then
  echo -e "  ${RED}VALIDATION FAILED${NC}"
  exit 1
else
  echo -e "  ${GREEN}ALL CHECKS PASSED${NC}"
  exit 0
fi
