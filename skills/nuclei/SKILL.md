---
name: "Nuclei"
description: "Fast and customizable vulnerability scanner based on simple YAML DSL templates."
version: "3.2.0"
category: "dast"
tags:
  - "vulnerability-scanner"
  - "dast"
  - "web-security"
  - "automation"
  - "ci-cd"
author: "ProjectDiscovery & Contributors"
license: "MIT"
upstream:
  repo: "https://github.com/projectdiscovery/nuclei"
  homepage: "https://nuclei.projectdiscovery.io"
  docs: "https://docs.projectdiscovery.io/tools/nuclei"
difficulty: 2
platforms:
  - claude-code
  - codex
  - antigravity
  - opencode
min_context: 8000
---

## Overview

Nuclei IS A fast, template-based vulnerability scanner focused on configurability, extensibility, and ease of use. It uses YAML-based templates to describe vulnerabilities, making it easy to write, share, and execute checks for various protocols (HTTP, DNS, TCP, FILE, etc.).

**Core Capabilities:**
- **Template-Based**: Over 8,000+ community-curated templates for CVEs, misconfigurations, and exposures.
- **Protocol Support**: Scans Web (HTTP/S), Network (TCP/SSL/DNS), Cloud, and File systems.
- **Automation-First**: Designed to be integrated into CI/CD pipelines and bug bounty workflows.
- **High Performance**: Parallel execution with smart rate limiting.

**When to Use:**
- **Regression Testing**: Verify if a specific CVE (e.g., Log4j) exists in your infrastructure.
- **Continuous Monitoring**: Run daily scans on new assets.
- **CI/CD Security**: Block pull requests that introduce known misconfigurations.
- **Attack Surface Management**: Quickly scan thousands of hosts for specific technologies.

## Prerequisites

- **OS**: Linux (Ubuntu/Debian/Arch), macOS, or Windows (WSL recommended).
- **Go**: Version 1.21+ (recommended for building from source).
- **Network**: Internet access to download templates from GitHub.
- **Permissions**: Authorized access to target systems (do NOT scan unauthorized targets).

## Installation

### Option 1: Binary Install (Recommended)

```bash
# Download latest binary
curl -s https://projectdiscovery.io/install-nuclei.sh | bash

# Verify installation
nuclei -version
```

### Option 2: Go Install (For latest dev version)

```bash
go install -v github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest

# Add Go bin to PATH if not already
export PATH=$PATH:$(go env GOPATH)/bin
```

### Option 3: Docker

```bash
docker pull projectdiscovery/nuclei:latest
docker run -it projectdiscovery/nuclei:latest -version
```

### Initial Setup

After installation, update the templates to the latest version:

```bash
nuclei -update-templates
```

## Usage

### Basic Scans

**Scan a single target:**

```bash
nuclei -u https://example.com
```

**Scan a list of targets:**

```bash
nuclei -l urls.txt
```

**Scan with specific severity:**

```bash
nuclei -u https://example.com -severity critical,high
```

### Advanced Template Filtering

**Scan for specific CVEs (e.g., 2023):**

```bash
nuclei -u https://example.com -tags cve,cve2023
```

**Scan for specific technologies (e.g., jira):**

```bash
nuclei -u https://jira.example.com -tags jira
```

**Exclude workflows and fuzzing templates (faster):**

```bash
nuclei -u https://example.com -et tags=fuzz,workflow
```

### Output & Integration

**Save results as JSON (for parsing):**

```bash
nuclei -u https://example.com -jsonl -o results.json
```

**Generate Markdown Report:**

```bash
nuclei -u https://example.com -me markdown_report/
```

## Workflow Examples

### Workflow 1: Rapid CVE Check (Log4j / Spring4Shell)

When a new critical CVE drops, use Nuclei to scan your entire perimeter immediately.

```bash
# 1. Update templates to get the latest CVE definitions
nuclei -update-templates

# 2. Run scan specifically for the CVE ID
nuclei -l all_assets.txt -id CVE-2021-44228 -o log4j_results.txt
```

### Workflow 2: CI/CD Pipeline Gate

Block deployment if high-severity vulnerabilities are found.

```yaml
# GitHub Actions Example
- name: Nuclei Scan
  uses: projectdiscovery/nuclei-action@v2
  with:
    target: "https://staging.example.com"
    severity: "critical,high"
    # Fail action if vulnerabilities are found
    flags: "-fail-on-severity critical,high"
```

### Workflow 3: Custom Template Development

Create a custom check for an internal vulnerability.

1. Create `custom-check.yaml`:

```yaml
id: internal-exposure-check
info:
  name: Internal Exposure Check
  severity: high
requests:
  - method: GET
    path:
      - "{{BaseURL}}/.env"
    matchers:
      - type: word
        words:
          - "AWS_ACCESS_KEY_ID"
```

2. Run it:

```bash
nuclei -u https://internal.example.com -t custom-check.yaml
```

## Troubleshooting

| Issue | Cause | Solution |
|---|---|---|
| `command not found` | Binary not in `$PATH` | Add install dir to PATH or use absolute path. |
| `templates not found` | Templates not downloaded | Run `nuclei -update-templates`. |
| `connection refused` | Firewall / WAF blocking | Use `-rate-limit` to slow down or whitelist IP. |
| `scan too slow` | Too many templates active | Use `-tags` or `-id` to limit scope. |
| `403 Forbidden` | WAF blocking User-Agent | Use `-H "User-Agent: Mozilla/5.0..."` to spoof UA. |

## References

- [Nuclei GitHub Repository](https://github.com/projectdiscovery/nuclei)
- [Nuclei Template Library](https://github.com/projectdiscovery/nuclei-templates)
- [Writing Nuclei Templates Guide](https://docs.projectdiscovery.io/templates/introduction)
- [ProjectDiscovery Discord](https://discord.gg/projectdiscovery)
