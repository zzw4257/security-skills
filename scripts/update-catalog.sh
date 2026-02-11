#!/usr/bin/env bash
# =============================================================================
# update-catalog.sh — Regenerate catalog.json and README.md skill table
#
# Scans all skills/*/metadata.json, merges into catalog.json,
# and regenerates the skill table in README.md.
#
# Usage:
#   ./scripts/update-catalog.sh
# =============================================================================
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CATALOG="$REPO_ROOT/catalog.json"
README="$REPO_ROOT/README.md"

echo "🔄 Scanning skills..."

# Generate catalog.json
python3 -c "
import json, os, glob, sys
from datetime import datetime

skills_dir = '$REPO_ROOT/skills'
catalog = {
    'version': '1.0.0',
    'generated_at': datetime.utcnow().strftime('%Y-%m-%dT%H:%M:%SZ'),
    'total_skills': 0,
    'categories': {},
    'skills': []
}

for meta_path in sorted(glob.glob(os.path.join(skills_dir, '*/metadata.json'))):
    skill_dir = os.path.dirname(meta_path)
    skill_id = os.path.basename(skill_dir)

    # Skip internal dirs
    if skill_id.startswith('_'):
        continue

    try:
        with open(meta_path) as f:
            meta = json.load(f)
        catalog['skills'].append(meta)
        cat = meta.get('category', 'uncategorized')
        catalog['categories'][cat] = catalog['categories'].get(cat, 0) + 1
    except Exception as e:
        print(f'⚠ Error reading {meta_path}: {e}', file=sys.stderr)

catalog['total_skills'] = len(catalog['skills'])

with open('$CATALOG', 'w') as f:
    json.dump(catalog, f, indent=2, ensure_ascii=False)

print(f'✅ catalog.json: {catalog[\"total_skills\"]} skills across {len(catalog[\"categories\"])} categories')

# Generate markdown table for README
lines = []
lines.append('| # | Skill ID | Name | Category | Difficulty | Upstream |')
lines.append('|--:|----------|------|----------|:----------:|----------|')

for i, s in enumerate(catalog['skills'], 1):
    diff_stars = '⭐' * s.get('difficulty', 1)
    upstream = s.get('upstream', {}).get('repo', 'N/A')
    if upstream != 'N/A':
        upstream = f'[Link]({upstream})'
    lines.append(f'| {i} | \`{s[\"id\"]}\` | {s[\"name\"]} | {s.get(\"category\",\"—\")} | {diff_stars} | {upstream} |')

table = '\n'.join(lines)
print(table)

# Write table marker file for README injection
with open('$REPO_ROOT/.generated-skill-table.md', 'w') as f:
    f.write(table)

print(f'✅ Skill table generated ({len(catalog[\"skills\"])} entries)')
"

# Inject table into README if markers exist
if grep -q '<!-- SKILL_TABLE_START -->' "$README" 2>/dev/null; then
  echo "📝 Injecting skill table into README.md..."
  python3 -c "
import re

with open('$README') as f:
    readme = f.read()

with open('$REPO_ROOT/.generated-skill-table.md') as f:
    table = f.read()

pattern = r'(<!-- SKILL_TABLE_START -->).*?(<!-- SKILL_TABLE_END -->)'
replacement = r'\1\n' + table + r'\n\2'
new_readme = re.sub(pattern, replacement, readme, flags=re.DOTALL)

with open('$README', 'w') as f:
    f.write(new_readme)
print('✅ README.md updated')
"
else
  echo "⚠ No <!-- SKILL_TABLE_START --> marker found in README.md, skipping injection"
fi

# Cleanup
rm -f "$REPO_ROOT/.generated-skill-table.md"

echo "✅ Catalog update complete!"
