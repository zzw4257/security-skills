# Security Skills Specification v1.0

> This document defines the **canonical structure** for every skill in this repository.
> All CI validation, catalog generation, and installation tooling are derived from this spec.

## Directory Layout

Every skill **MUST** reside under `skills/<skill-id>/` where `<skill-id>` is a lowercase kebab-case identifier (e.g. `nuclei`, `struq`, `agent-fuzz`).

```
skills/<skill-id>/
├── SKILL.md            # [REQUIRED] Main instruction file
├── metadata.json       # [REQUIRED] Machine-readable metadata
├── README.md           # [RECOMMENDED] Human-readable overview
├── scripts/            # [OPTIONAL]  Helper scripts & utilities
├── examples/           # [OPTIONAL]  Usage examples & demos
├── resources/          # [OPTIONAL]  Templates, configs, wordlists, etc.
└── prompts/            # [OPTIONAL]  Prompt templates for LLM-assisted usage
```

## `SKILL.md` (Required)

The main instruction file. Must include YAML frontmatter followed by markdown content.

### Frontmatter Schema

```yaml
---
name: "Human-readable skill name"          # Required
description: "One-line description"        # Required
version: "1.0.0"                           # Required, semver
category: "category-tag"                   # Required, see Category Taxonomy
tags:                                      # Required, at least 1
  - "tag1"
  - "tag2"
author: "Author Name <email>"             # Required
license: "MIT"                            # Required
upstream:                                  # Required
  repo: "https://github.com/org/repo"     # Original tool repository
  homepage: "https://example.com"         # Optional
  paper: "https://arxiv.org/abs/..."      # Optional, for research tools
difficulty: 3                             # Required, 1-5 scale
platforms:                                # Required
  - claude-code
  - codex
  - antigravity
  - opencode
min_context: 4096                         # Optional, minimum context window
---
```

### Markdown Body

The body **MUST** contain the following H2 sections (in order):

1. `## Overview` — What this tool does, when to use it
2. `## Prerequisites` — System dependencies, API keys, hardware requirements
3. `## Installation` — Step-by-step installation of the underlying tool
4. `## Usage` — Core usage patterns with examples
5. `## Workflow Examples` — End-to-end workflow demonstrations
6. `## Troubleshooting` — Common issues and solutions
7. `## References` — Links to docs, papers, related skills

## `metadata.json` (Required)

Machine-readable metadata for catalog generation and installer tooling.

```json
{
  "$schema": "../_schema/skill-metadata.schema.json",
  "id": "skill-id",
  "name": "Human Readable Name",
  "version": "1.0.0",
  "category": "category-tag",
  "tags": ["tag1", "tag2"],
  "description": "One-line description",
  "author": "Author Name",
  "license": "MIT",
  "upstream": {
    "repo": "https://github.com/org/repo",
    "stars": 12345,
    "last_updated": "2026-02-11"
  },
  "difficulty": 3,
  "platforms": ["claude-code", "codex", "antigravity", "opencode"],
  "dependencies": {
    "system": ["python3", "git"],
    "python": ["requests>=2.28"],
    "tools": ["docker"]
  },
  "created_at": "2026-02-11",
  "updated_at": "2026-02-11"
}
```

## Category Taxonomy

| Category ID | Label | Description |
|---|---|---|
| `prompt-injection` | Prompt Injection | Attack & defense for prompt injection |
| `agent-security` | Agent Security | LLM agent vulnerability detection, fuzzing, tool-chain security |
| `mcp-security` | MCP Security | Model Context Protocol ecosystem security |
| `backdoor-security` | Backdoor Security | LLM/model backdoor attack & detection |
| `supply-chain` | Supply Chain Security | Model & software supply chain security |
| `watermark` | Watermark & Provenance | LLM watermarking attack & defense |
| `content-safety` | Content Safety | Jailbreak, T2I safety, content filtering |
| `vuln-detection` | Vulnerability Detection | Code/binary/firmware vulnerability discovery |
| `auto-patch` | Automated Patching | Automated vulnerability repair & CRS |
| `serving-security` | Serving Security | LLM serving infrastructure threats |
| `sast` | SAST | Static Application Security Testing |
| `dast` | DAST | Dynamic Application Security Testing |
| `sca-sbom` | SCA & SBOM | Software Composition Analysis & SBOM |
| `secrets` | Secrets Detection | Credential & secret leak detection |
| `iac-security` | IaC Security | Infrastructure-as-Code security scanning |
| `container-k8s` | Container & K8s | Container, Kubernetes, cloud-native security |
| `runtime-security` | Runtime Security | Runtime behavior detection & response |
| `waf` | WAF | Web Application Firewall |
| `network-recon` | Network Recon | Network scanning & reconnaissance |
| `pentest` | Penetration Testing | Authorized penetration testing frameworks |
| `firmware` | Firmware Security | IoT/embedded firmware analysis |

## Difficulty Scale

| Level | Label | Meaning |
|---|---|---|
| 1 | Trivial | Single command, no dependencies |
| 2 | Easy | Few dependencies, clear docs |
| 3 | Medium | Multiple components, API keys, or GPU |
| 4 | Hard | Complex setup, specialized hardware |
| 5 | Expert | Full system, custom infra, multi-day setup |

## Validation Rules

The CI pipeline enforces the following rules on every PR:

1. **Directory name** matches `^[a-z][a-z0-9-]*$`
2. **`SKILL.md` exists** and has valid YAML frontmatter with all required fields
3. **`metadata.json` exists** and validates against the JSON schema
4. **Frontmatter ↔ metadata.json consistency**: `id`, `name`, `version`, `category` must match
5. **Required sections** in SKILL.md body: Overview, Prerequisites, Installation, Usage
6. **No empty required fields**
7. **Category** is from the taxonomy above
8. **Difficulty** is 1–5
9. **At least one platform** is listed
10. **Version** follows semver
