# 🛡️ Security Skills Collection

> **面向 AI 编程助手的安全工具技能大全** — 覆盖 LLM/Agent 安全、漏洞检测、供应链安全、云原生安全、DevSecOps 等方向。
>
> 兼容 **Claude Code** · **Codex** · **Antigravity** · **OpenCode** 等主流 AI 编程助手。

[![Validate Skills](https://github.com/YOU/security-skills/actions/workflows/validate-skill.yml/badge.svg)](https://github.com/YOU/security-skills/actions/workflows/validate-skill.yml)
[![Update Catalog](https://github.com/YOU/security-skills/actions/workflows/update-catalog.yml/badge.svg)](https://github.com/YOU/security-skills/actions/workflows/update-catalog.yml)
[![Skills](https://img.shields.io/badge/dynamic/json?url=https://raw.githubusercontent.com/YOU/security-skills/main/catalog.json&query=$.total_skills&label=Skills&color=blue)](catalog.json)

## ⚡ Quick Install

```bash
# Install all skills for Claude Code (current project)
./scripts/install.sh --target claude-code

# Install all skills for Codex
./scripts/install.sh --target codex

# Install all skills for Antigravity
./scripts/install.sh --target antigravity

# Install specific skills only
./scripts/install.sh --target claude-code --skills nuclei,trivy,semgrep

# Install globally
./scripts/install.sh --target global

# List available skills
./scripts/install.sh --list
```

## 📋 Skill Catalog

<!-- SKILL_TABLE_START -->
| # | Skill ID | Name | Category | Difficulty | Upstream |
|--:|----------|------|----------|:----------:|----------|
| 1 | `adaptive-attack-agent` | AdaptiveAttackAgent | prompt-injection | ⭐⭐⭐ | [Link](https://github.com/uiuc-kang-lab/AdaptiveAttackAgent) |
| 2 | `agent-fuzz` | AgentFuzz | agent-security | ⭐⭐⭐⭐ | [Link](https://github.com/LFYSec/AgentFuzz) |
| 3 | `bait` | BAIT | backdoor-security | ⭐⭐⭐ | [Link](https://github.com/SolidShen/BAIT) |
| 4 | `cache-me-catch-you` | Cache Me Catch You | serving-security | ⭐⭐⭐⭐ | [Link](https://github.com/LIANGDEHWU/cachemeifyoucan) |
| 5 | `char-removal-wm` | Character Removal for Watermark | watermark | ⭐⭐⭐ | [Link](https://github.com/plll4zzx/CharacterRemoval4WM) |
| 6 | `checkov` | Checkov | iac-security | ⭐⭐ | [Link](https://github.com/bridgecrewio/checkov) |
| 7 | `chord` | Chord | agent-security | ⭐⭐⭐⭐ | [Link](https://github.com/systemsecurity-uiuc/Chord) |
| 8 | `codeql` | CodeQL | sast | ⭐⭐⭐ | [Link](https://github.com/github/codeql) |
| 9 | `dependency-check` | OWASP Dependency-Check | sca-sbom | ⭐⭐ | [Link](https://github.com/dependency-check/DependencyCheck) |
| 10 | `embedx` | EmbedX | backdoor-security | ⭐⭐⭐⭐ | [Link](https://github.com/lunan0320/EmbedX) |
| 11 | `falco` | Falco | runtime-security | ⭐⭐⭐ | [Link](https://github.com/falcosecurity/falco) |
| 12 | `firm-agent` | FirmAgent | firmware | ⭐⭐⭐⭐⭐ | [Link](https://github.com/LeeHun9/FirmAgent) |
| 13 | `fuzzing-brain` | Fuzzing Brain | auto-patch | ⭐⭐⭐⭐⭐ | [Link](https://github.com/o2lab/afc-crs-all-you-need-is-a-fuzzing-brain) |
| 14 | `gatekeeper` | OPA Gatekeeper | container-k8s | ⭐⭐⭐ | [Link](https://github.com/open-policy-agent/gatekeeper) |
| 15 | `gitleaks` | Gitleaks | secrets | ⭐⭐ | [Link](https://github.com/gitleaks/gitleaks) |
| 16 | `jail-fuzzer` | JailFuzzer | content-safety | ⭐⭐⭐⭐ | [Link](https://github.com/YingkaiD/JailFuzzer) |
| 17 | `kube-bench` | kube-bench | container-k8s | ⭐⭐ | [Link](https://github.com/aquasecurity/kube-bench) |
| 18 | `mcptox` | MCPTox | mcp-security | ⭐⭐⭐ | [Link](https://github.com/zhiqiangwang4/MCPTox-Benchmark) |
| 19 | `metasploit` | Metasploit Framework | pentest | ⭐⭐⭐⭐ | [Link](https://github.com/rapid7/metasploit-framework) |
| 20 | `modsecurity` | ModSecurity | waf | ⭐⭐⭐ | [Link](https://github.com/owasp-modsecurity/ModSecurity) |
| 21 | `nikto` | Nikto | dast | ⭐⭐ | [Link](https://github.com/sullo/nikto) |
| 22 | `nuclei-templates` | Nuclei Templates | dast | ⭐ | [Link](https://github.com/projectdiscovery/nuclei-templates) |
| 23 | `nuclei` | Nuclei | dast | ⭐⭐ | [Link](https://github.com/projectdiscovery/nuclei) |
| 24 | `obli-injection` | ObliInjection | prompt-injection | ⭐⭐⭐ | [Link](https://github.com/ReachalWang/ObliInjection) |
| 25 | `openvas` | OpenVAS Scanner | dast | ⭐⭐⭐⭐ | [Link](https://github.com/greenbone/openvas-scanner) |
| 26 | `semgrep` | Semgrep | sast | ⭐⭐ | [Link](https://github.com/semgrep/semgrep) |
| 27 | `struq` | StruQ | prompt-injection | ⭐⭐⭐⭐ | [Link](https://github.com/Sizhe-Chen/StruQ) |
| 28 | `syft` | Syft | sca-sbom | ⭐⭐ | [Link](https://github.com/anchore/syft) |
| 29 | `tensor-abuse` | TensorAbuse | supply-chain | ⭐⭐⭐⭐ | [Link](https://github.com/ZJU-SEC/TensorAbuse) |
| 30 | `trivy` | Trivy | sca-sbom | ⭐⭐ | [Link](https://github.com/aquasecurity/trivy) |
| 31 | `vuln-llm-r` | VulnLLM-R | vuln-detection | ⭐⭐⭐⭐ | [Link](https://github.com/ucsb-mlsec/VulnLLM-R) |
| 32 | `zap` | OWASP ZAP | dast | ⭐⭐⭐ | [Link](https://github.com/zaproxy/zaproxy) |
<!-- SKILL_TABLE_END -->

> 📊 Full machine-readable catalog: [`catalog.json`](catalog.json)

## 🗂️ Skill Roadmap

### 🔬 AI/Agent Security Research (from AI4SC survey)

| # | Skill ID | Tool Name | Category | Upstream | Status |
|--:|----------|-----------|----------|----------|:------:|
| 1 | `struq` | StruQ | prompt-injection | [GitHub](https://github.com/Sizhe-Chen/StruQ) | 📋 |
| 2 | `agent-fuzz` | AgentFuzz | agent-security | [GitHub](https://github.com/LFYSec/AgentFuzz) | 📋 |
| 3 | `chord` | Chord (XTHP Scanner) | agent-security | [GitHub](https://github.com/systemsecurity-uiuc/Chord) | 📋 |
| 4 | `obli-injection` | ObliInjection | prompt-injection | [GitHub](https://github.com/ReachalWang/ObliInjection) | 📋 |
| 5 | `adaptive-attack-agent` | AdaptiveAttackAgent | prompt-injection | [GitHub](https://github.com/uiuc-kang-lab/AdaptiveAttackAgent) | 📋 |
| 6 | `mcptox` | MCPTox Benchmark | mcp-security | [GitHub](https://github.com/zhiqiangwang4/MCPTox-Benchmark) | 📋 |
| 7 | `cache-me-catch-you` | CacheMeIfYouCan | serving-security | [GitHub](https://github.com/LIANGDEHWU/cachemeifyoucan) | 📋 |
| 8 | `firm-agent` | FirmAgent | firmware | [GitHub](https://github.com/LeeHun9/FirmAgent) | 📋 |
| 9 | `vuln-llm-r` | VulnLLM-R | vuln-detection | [GitHub](https://github.com/ucsb-mlsec/VulnLLM-R) | 📋 |
| 10 | `fuzzing-brain` | Fuzzing Brain (AIxCC CRS) | auto-patch | [GitHub](https://github.com/o2lab/afc-crs-all-you-need-is-a-fuzzing-brain) | 📋 |
| 11 | `tensor-abuse` | TensorAbuse | supply-chain | [GitHub](https://github.com/ZJU-SEC/TensorAbuse) | 📋 |
| 12 | `bait` | BAIT (Backdoor Scanner) | backdoor-security | [GitHub](https://github.com/SolidShen/BAIT) | 📋 |
| 13 | `jail-fuzzer` | JailFuzzer | content-safety | [GitHub](https://github.com/YingkaiD/JailFuzzer) | 📋 |
| 14 | `char-removal-wm` | CharacterRemoval4WM | watermark | [GitHub](https://github.com/plll4zzx/CharacterRemoval4WM) | 📋 |
| 15 | `embedx` | EmbedX | backdoor-security | [GitHub](https://github.com/lunan0320/EmbedX) | 📋 |

### 🔧 Production Security Tools (from SC tools survey)

| # | Skill ID | Tool Name | Category | Upstream | Status |
|--:|----------|-----------|----------|----------|:------:|
| 16 | `trivy` | Trivy | sca-sbom | [GitHub](https://github.com/aquasecurity/trivy) | 📋 |
| 17 | `nuclei` | Nuclei | dast | [GitHub](https://github.com/projectdiscovery/nuclei) | 📋 |
| 18 | `nuclei-templates` | Nuclei Templates | dast | [GitHub](https://github.com/projectdiscovery/nuclei-templates) | 📋 |
| 19 | `zap` | OWASP ZAP | dast | [GitHub](https://github.com/zaproxy/zaproxy) | 📋 |
| 20 | `openvas` | OpenVAS Scanner | dast | [GitHub](https://github.com/greenbone/openvas-scanner) | 📋 |
| 21 | `nikto` | Nikto | dast | [GitHub](https://github.com/sullo/nikto) | 📋 |
| 22 | `sqlmap` | sqlmap | pentest | [GitHub](https://github.com/sqlmapproject/sqlmap) | 📋 |
| 23 | `nmap` | Nmap | network-recon | [GitHub](https://github.com/nmap/nmap) | 📋 |
| 24 | `metasploit` | Metasploit Framework | pentest | [GitHub](https://github.com/rapid7/metasploit-framework) | 📋 |
| 25 | `semgrep` | Semgrep | sast | [GitHub](https://github.com/semgrep/semgrep) | 📋 |
| 26 | `codeql` | CodeQL | sast | [GitHub](https://github.com/github/codeql) | 📋 |
| 27 | `dependency-check` | OWASP Dependency-Check | sca-sbom | [GitHub](https://github.com/dependency-check/DependencyCheck) | 📋 |
| 28 | `syft` | Syft | sca-sbom | [GitHub](https://github.com/anchore/syft) | 📋 |
| 29 | `gitleaks` | Gitleaks | secrets | [GitHub](https://github.com/gitleaks/gitleaks) | 📋 |
| 30 | `checkov` | Checkov | iac-security | [GitHub](https://github.com/bridgecrewio/checkov) | 📋 |
| 31 | `falco` | Falco | runtime-security | [GitHub](https://github.com/falcosecurity/falco) | 📋 |
| 32 | `gatekeeper` | OPA Gatekeeper | container-k8s | [GitHub](https://github.com/open-policy-agent/gatekeeper) | 📋 |
| 33 | `kube-bench` | kube-bench | container-k8s | [GitHub](https://github.com/aquasecurity/kube-bench) | 📋 |
| 34 | `modsecurity` | ModSecurity | waf | [GitHub](https://github.com/owasp-modsecurity/ModSecurity) | 📋 |

> **Status**: 📋 = Planned · 🚧 = In Progress · ✅ = Complete · ❌ = Removed

## 🏗️ Repository Architecture

```
security-skills/
├── README.md                          ← You are here
├── SKILL_SPEC.md                      ← Skill structure specification
├── CONTRIBUTING.md                    ← How to contribute
├── catalog.json                       ← Auto-generated skill catalog
├── LICENSE
│
├── .github/
│   ├── workflows/
│   │   ├── validate-skill.yml         ← CI: validate skills on PR
│   │   └── update-catalog.yml         ← CI: auto-update catalog on merge
│   ├── PULL_REQUEST_TEMPLATE.md
│   └── ISSUE_TEMPLATE/
│       └── new-skill.md
│
├── scripts/
│   ├── validate-skill.sh              ← Validate skill structure
│   ├── update-catalog.sh              ← Regenerate catalog & README table
│   ├── new-skill.sh                   ← Scaffold a new skill
│   └── install.sh                     ← Multi-target installer
│
├── skills/
│   ├── _schema/
│   │   └── skill-metadata.schema.json ← JSON Schema for metadata validation
│   ├── _template/                     ← Reference template
│   │   ├── SKILL.md
│   │   ├── metadata.json
│   │   └── README.md
│   ├── nuclei/                        ← Example: each skill directory
│   │   ├── SKILL.md
│   │   ├── metadata.json
│   │   ├── scripts/
│   │   ├── examples/
│   │   └── resources/
│   └── ...
│
└── references/                        ← Research & survey source documents
    ├── 2025-2026 AI4SC.md
    └── 2024-2026 SC方向工具总结.md
```

## 🔄 Workflow

### For Maintainers

```
 Edit skill → validate-skill.sh → push to main → CI validates → auto-update catalog
```

### For Contributors

```
 Fork → new-skill.sh → edit → validate-skill.sh → PR → CI validates → review → merge → auto-update catalog
```

### For Users

```
 install.sh --target <tool> → skills copied to tool's skill directory → ready to use
```

## 🤖 Using with AI Coding Assistants

After installing, simply tell your AI assistant:

```
"帮我用 Nuclei 对目标 example.com 做漏洞扫描"
"使用 Trivy 扫描当前项目的容器镜像安全问题"
"用 Semgrep 检查代码中的安全漏洞"
```

The AI will automatically reference the installed skill files for accurate, up-to-date guidance.

## 📄 License

MIT — See [LICENSE](LICENSE)
