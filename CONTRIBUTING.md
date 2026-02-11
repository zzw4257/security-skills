# Contributing to Security Skills

感谢你对本项目的关注！以下是贡献指南。

## 🚀 Quick Start

### 1. Fork & Clone

```bash
git clone https://github.com/YOUR_USERNAME/security-skills.git
cd security-skills
```

### 2. Create a New Skill

```bash
# Use the scaffolding script
./scripts/new-skill.sh my-tool --name "My Tool" --category vuln-detection

# This creates skills/my-tool/ with all required files
```

### 3. Develop Your Skill

Edit the generated files:

| File | What to do |
|---|---|
| `skills/my-tool/SKILL.md` | Write the real usage guide (see [SKILL_SPEC.md](SKILL_SPEC.md)) |
| `skills/my-tool/metadata.json` | Fill in upstream repo, dependencies, etc. |
| `skills/my-tool/scripts/` | Add any helper scripts |
| `skills/my-tool/examples/` | Add working examples |

### Gold Standard

### 1. skill Structure

We follow a strict directory structure. **Please use [skills/nuclei](../skills/nuclei) as the Gold Standard reference.**

A high-quality skill MUST include:
1.  **`SKILL.md`**: The brain. detailed usage, workflows, and troubleshooting.
2.  **`metadata.json`**: The passport. Strict dependencies and upstream info.
3.  **`scripts/install.sh`**: **Crucial.** A robust, self-contained installer (see Nuclei's example).
4.  **`prompts/`**: AI-ready prompts (e.g., `scan-basic.md`) to help agents use the tool effectively.
5.  **`examples/`**: Real-world config files or usage examples.

```bash
skills/<skill-id>/
├── SKILL.md              # 📄 REQUIRED: Comprehensive documentation
├── metadata.json         # 📄 REQUIRED: Machine-readable metadata
├── README.md             # 📄 REQUIRED: Human-readable entry point
├── scripts/
│   └── install.sh        # 🛠️ HIGHLY RECOMMENDED: Auto-installer script
├── prompts/              # 🤖 HIGHLY RECOMMENDED: AI prompts (CoT, etc.)
│   └── scan-basic.md
└── examples/             # 📂 RECOMMENDED: Real-world usages
    └── config.yaml
```

### 4. Validate

```bash
./scripts/validate-skill.sh skills/my-tool
```

### 5. Submit

```bash
git checkout -b skill/my-tool
git add skills/my-tool/
git commit -m "feat(skill): add my-tool"
git push origin skill/my-tool
# Open a PR on GitHub
```

## 📐 Skill Structure Specification

See **[SKILL_SPEC.md](SKILL_SPEC.md)** for the complete specification including:

- Directory layout & required files
- YAML frontmatter schema
- Required markdown sections
- Category taxonomy
- Validation rules

## 🤖 Using AI to Write Skills

All compatible tools (Claude Code, Codex, Antigravity, OpenCode) have built-in skill creation capabilities. Simply ask:

> "帮我写一个关于 Nuclei 漏洞扫描器的 skill，按照 SKILL_SPEC.md 的规范"

The AI will read the spec and generate compliant files. You only need to review and validate.

## 📋 Contribution Workflow

```
Fork → Branch → Scaffold → Write → Validate → PR → CI Check → Review → Merge
                                                        ↓
                                              Auto-update catalog.json & README
```

### For Maintainers (Direct Push)

如果你有直接 push 权限：

1. 在本地创建 skill 并验证
2. Push 到 `main` 分支
3. CI 自动验证 + 更新 catalog

### For External Contributors (PR)

1. Fork the repository
2. Create a feature branch: `skill/<tool-name>`
3. Add your skill following the spec
4. Open a PR — CI will automatically validate
5. Address review feedback
6. Merge after approval

## ✅ Quality Standards

### Must Have
- Working installation instructions (tested on Ubuntu 22.04+)
- At least one functional usage example
- Correct upstream repository link
- Appropriate difficulty rating
- Security/compliance disclaimers where needed

### Nice to Have
- Multiple workflow examples
- Helper scripts for common tasks
- Prompt templates for LLM-assisted usage
- Troubleshooting section with real issues

## 🏷️ Commit Convention

```
feat(skill): add <skill-id>        # New skill
fix(skill): fix <skill-id> ...     # Fix existing skill
docs: update contributing guide     # Documentation
ci: improve validation workflow     # CI/automation
chore: update catalog               # Maintenance
```

## ⚠️ Security & Ethics

- **Red team / offensive tools**: Must include authorization disclaimers
- **Attack research tools**: Must note "仅限授权研究环境"
- **No malware**: Do not include actual malicious payloads
- **Responsible disclosure**: Follow upstream project's disclosure policies
