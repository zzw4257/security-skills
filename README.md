# 🛡️ Security Skills Collection

> **The Definitive Security Tool Catalog for AI Agents.**
>
> 兼容 **Claude Code** · **Codex** · **Antigravity** · **OpenCode** 等主流 AI 编程助手。

[![Validate Skills](https://github.com/YOU/security-skills/actions/workflows/validate-skill.yml/badge.svg)](https://github.com/YOU/security-skills/actions/workflows/validate-skill.yml)
[![Update Catalog](https://github.com/YOU/security-skills/actions/workflows/update-catalog.yml/badge.svg)](https://github.com/YOU/security-skills/actions/workflows/update-catalog.yml)
[![Skills](https://img.shields.io/badge/dynamic/json?url=https://raw.githubusercontent.com/YOU/security-skills/main/catalog.json&query=$.total_skills&label=Skills&color=blue)](catalog.json)

## 🌟 Featured Skill: Nuclei (Gold Standard)

We have implemented **Nuclei** as a "Gold Standard" skill, demonstrating the full capability of this repository:
- **[View Nuclei Skill](skills/nuclei/README.md)**
- Includes: Automated Installer, AI Prompts (CoT), Custom Templates, and CI/CD Workflows.

## ⚡ Quick Install

```bash
# Install for Claude Code (current user)
./scripts/install.sh --target claude-code

# Install specific skills
./scripts/install.sh --target claude-code --skills nuclei,trivy

# List all 32 available skills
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

## 🤖 How to Use

1. **Install**: Run the installer script.
2. **Prompt**: Ask your AI assistant to use the tool.

```
"Use Nuclei to scan example.com for critical CVEs using the cve-2023 template."
```

The AI will leverage the installed prompts and scripts to execute the task accurately.

## 🏗️ Contributions

See [CONTRIBUTING.md](CONTRIBUTING.md) to add new skills using the [SKILL_SPEC.md](SKILL_SPEC.md).

## 📄 License

MIT
