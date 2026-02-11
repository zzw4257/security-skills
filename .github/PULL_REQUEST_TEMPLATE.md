## Skill PR Checklist

**Skill ID**: `skills/___________`

### Pre-submit Checks

- [ ] `SKILL.md` has valid YAML frontmatter with all required fields
- [ ] `metadata.json` exists and is valid JSON
- [ ] `metadata.json` → `id` matches directory name
- [ ] All required sections present: Overview, Prerequisites, Installation, Usage
- [ ] `./scripts/validate-skill.sh skills/<my-skill>` passes locally
- [ ] Category is from the [taxonomy](SKILL_SPEC.md#category-taxonomy)
- [ ] Difficulty is rated 1–5
- [ ] At least one platform listed
- [ ] Upstream repo link is correct and accessible

### Content Quality

- [ ] Overview clearly explains what the tool does and when to use it
- [ ] Prerequisites list all system/API/hardware requirements
- [ ] Installation steps are tested and reproducible
- [ ] Usage examples are functional (not just placeholder)
- [ ] Security/compliance notes included where applicable

### Type of Change

- [ ] New skill
- [ ] Update existing skill
- [ ] Fix/correction
- [ ] Infrastructure/scripts change

### Notes

<!-- Any additional context for reviewers -->
