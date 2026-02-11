# Nuclei - Fast & Template-Based Vulnerability Scanner

> **The Swiss Army Knife of Modern Bug Bounties & CI/CD Security.**

Nuclei uses simple YAML templates to send requests across targets, offering zero false positives and massive scalability. It supports TCP, DNS, HTTP, File, and more.

## 🚀 Quick Start

```bash
# Install Nuclei
./scripts/install.sh

# Run a basic scan against example.com
nuclei -u https://example.com
```

## 📂 Learn by Example

We provide ready-to-use resources to help you master Nuclei:

### 1. Custom Templates (`examples/`)
- **[Spring Boot Actuator Check](examples/cve-2023-sample.yaml)**: A real-world example of how to write a custom YAML template to detect Spring Boot exposure.

### 2. Automation Scripts (`scripts/`)
- **[Install Script](scripts/install.sh)**: Automated installer that handles dependencies and updates templates.

### 3. AI Prompts (`prompts/`)
- **[Basic Scan Protocol](prompts/scan-basic.md)**: A structured prompt designed for AI agents to execute safe, comprehensive scans.

## 📚 Documentation
- [Official Documentation](https://docs.projectdiscovery.io/tools/nuclei)
- [Template Library](https://github.com/projectdiscovery/nuclei-templates)

## ✨ Why Nuclei?
- **Community-Driven**: Over 8,000+ templates.
- **Fast**: Can scan thousands of hosts in minutes.
- **Extensible**: Write your own checks in simple YAML.
- ** CI/CD Friendly**: JSON output and easy integration.
