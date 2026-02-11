#!/usr/bin/env python3
"""
Batch create skill scaffolds with proper metadata
"""
import subprocess
import json
import os
from pathlib import Path

REPO_ROOT = Path(__file__).parent.parent
SKILLS_DIR = REPO_ROOT / "skills"

# All skills to create (sqlmap and nmap excluded per user request)
SKILLS = [
    # AI/Agent Security Research
    {"id": "struq", "name": "StruQ", "category": "prompt-injection", "repo": "https://github.com/Sizhe-Chen/StruQ", "difficulty": 4, "desc": "Defending against prompt injection with structured queries"},
    {"id": "agent-fuzz", "name": "AgentFuzz", "category": "agent-security", "repo": "https://github.com/LFYSec/AgentFuzz", "difficulty": 4, "desc": "Automatic detection of taint-style vulnerabilities in LLM-based agents"},
    {"id": "chord", "name": "Chord", "category": "agent-security", "repo": "https://github.com/systemsecurity-uiuc/Chord", "difficulty": 4, "desc": "Cross-tool harvesting and polluting scanner for multi-tool LLM agents"},
    {"id": "obli-injection", "name": "ObliInjection", "category": "prompt-injection", "repo": "https://github.com/ReachalWang/ObliInjection", "difficulty": 3, "desc": "Order-oblivious prompt injection attack to LLM agents"},
    {"id": "adaptive-attack-agent", "name": "AdaptiveAttackAgent", "category": "prompt-injection", "repo": "https://github.com/uiuc-kang-lab/AdaptiveAttackAgent", "difficulty": 3, "desc": "Adaptive attacks against indirect prompt injection defenses"},
    {"id": "mcptox", "name": "MCPTox", "category": "mcp-security", "repo": "https://github.com/zhiqiangwang4/MCPTox-Benchmark", "difficulty": 3, "desc": "Benchmark for tool poisoning attacks on MCP servers"},
    {"id": "cache-me-catch-you", "name": "Cache Me Catch You", "category": "serving-security", "repo": "https://github.com/LIANGDEHWU/cachemeifyoucan", "difficulty": 4, "desc": "Cache-related security threats in LLM serving frameworks"},
    {"id": "firm-agent", "name": "FirmAgent", "category": "firmware", "repo": "https://github.com/LeeHun9/FirmAgent", "difficulty": 5, "desc": "Leveraging fuzzing to assist LLM agents with IoT firmware vulnerability discovery"},
    {"id": "vuln-llm-r", "name": "VulnLLM-R", "category": "vuln-detection", "repo": "https://github.com/ucsb-mlsec/VulnLLM-R", "difficulty": 4, "desc": "Specialized reasoning LLM with agent scaffold for vulnerability detection"},
    {"id": "fuzzing-brain", "name": "Fuzzing Brain", "category": "auto-patch", "repo": "https://github.com/o2lab/afc-crs-all-you-need-is-a-fuzzing-brain", "difficulty": 5, "desc": "LLM-powered system for automated vulnerability detection and patching"},
    {"id": "tensor-abuse", "name": "TensorAbuse", "category": "supply-chain", "repo": "https://github.com/ZJU-SEC/TensorAbuse", "difficulty": 4, "desc": "Model supply chain attacks using TensorFlow API abuse"},
    {"id": "bait", "name": "BAIT", "category": "backdoor-security", "repo": "https://github.com/SolidShen/BAIT", "difficulty": 3, "desc": "LLM backdoor scanning by inverting attack target"},
    {"id": "jail-fuzzer", "name": "JailFuzzer", "category": "content-safety", "repo": "https://github.com/YingkaiD/JailFuzzer", "difficulty": 4, "desc": "Organized fuzzing for jailbreaking text-to-image models with LLM-based agents"},
    {"id": "char-removal-wm", "name": "Character Removal for Watermark", "category": "watermark", "repo": "https://github.com/plll4zzx/CharacterRemoval4WM", "difficulty": 3, "desc": "Character-level perturbations to disrupt LLM watermarks"},
    {"id": "embedx", "name": "EmbedX", "category": "backdoor-security", "repo": "https://github.com/lunan0320/EmbedX", "difficulty": 4, "desc": "Embedding-based cross-trigger backdoor attack against LLMs"},
    
    # Production Security Tools
    {"id": "trivy", "name": "Trivy", "category": "sca-sbom", "repo": "https://github.com/aquasecurity/trivy", "difficulty": 2, "desc": "Comprehensive scanner for vulnerabilities, misconfigurations, secrets, and SBOM"},
    {"id": "nuclei", "name": "Nuclei", "category": "dast", "repo": "https://github.com/projectdiscovery/nuclei", "difficulty": 2, "desc": "Fast template-based vulnerability scanner"},
    {"id": "nuclei-templates", "name": "Nuclei Templates", "category": "dast", "repo": "https://github.com/projectdiscovery/nuclei-templates", "difficulty": 1, "desc": "Community-curated vulnerability templates for Nuclei"},
    {"id": "zap", "name": "OWASP ZAP", "category": "dast", "repo": "https://github.com/zaproxy/zaproxy", "difficulty": 3, "desc": "Web application security scanner with proxy and active/passive scanning"},
    {"id": "openvas", "name": "OpenVAS Scanner", "category": "dast", "repo": "https://github.com/greenbone/openvas-scanner", "difficulty": 4, "desc": "Full-featured vulnerability scanner engine"},
    {"id": "nikto", "name": "Nikto", "category": "dast", "repo": "https://github.com/sullo/nikto", "difficulty": 2, "desc": "Web server scanner for dangerous files and misconfigurations"},
    {"id": "metasploit", "name": "Metasploit Framework", "category": "pentest", "repo": "https://github.com/rapid7/metasploit-framework", "difficulty": 4, "desc": "Penetration testing framework (authorized use only)"},
    {"id": "semgrep", "name": "Semgrep", "category": "sast", "repo": "https://github.com/semgrep/semgrep", "difficulty": 2, "desc": "Lightweight static analysis with custom rules"},
    {"id": "codeql", "name": "CodeQL", "category": "sast", "repo": "https://github.com/github/codeql", "difficulty": 3, "desc": "Semantic code analysis engine for finding vulnerabilities"},
    {"id": "dependency-check", "name": "OWASP Dependency-Check", "category": "sca-sbom", "repo": "https://github.com/dependency-check/DependencyCheck", "difficulty": 2, "desc": "Software composition analysis tool for detecting known vulnerabilities"},
    {"id": "syft", "name": "Syft", "category": "sca-sbom", "repo": "https://github.com/anchore/syft", "difficulty": 2, "desc": "Generate SBOM from container images and filesystems"},
    {"id": "gitleaks", "name": "Gitleaks", "category": "secrets", "repo": "https://github.com/gitleaks/gitleaks", "difficulty": 2, "desc": "Detect and prevent hardcoded secrets in git repos"},
    {"id": "checkov", "name": "Checkov", "category": "iac-security", "repo": "https://github.com/bridgecrewio/checkov", "difficulty": 2, "desc": "Static code analysis for infrastructure-as-code"},
    {"id": "falco", "name": "Falco", "category": "runtime-security", "repo": "https://github.com/falcosecurity/falco", "difficulty": 3, "desc": "Cloud-native runtime security and threat detection"},
    {"id": "gatekeeper", "name": "OPA Gatekeeper", "category": "container-k8s", "repo": "https://github.com/open-policy-agent/gatekeeper", "difficulty": 3, "desc": "Kubernetes admission controller for policy enforcement"},
    {"id": "kube-bench", "name": "kube-bench", "category": "container-k8s", "repo": "https://github.com/aquasecurity/kube-bench", "difficulty": 2, "desc": "Check Kubernetes clusters against CIS Kubernetes Benchmark"},
    {"id": "modsecurity", "name": "ModSecurity", "category": "waf", "repo": "https://github.com/owasp-modsecurity/ModSecurity", "difficulty": 3, "desc": "Open-source web application firewall engine"},
]

def create_skill(skill_info):
    """Create a skill using new-skill.sh and update metadata"""
    skill_id = skill_info["id"]
    skill_dir = SKILLS_DIR / skill_id
    
    if skill_dir.exists():
        print(f"⏭️  Skipping {skill_id} (already exists)")
        return
    
    print(f"🆕 Creating {skill_id}...")
    
    # Run new-skill.sh
    subprocess.run([
        str(REPO_ROOT / "scripts" / "new-skill.sh"),
        skill_id,
        "--name", skill_info["name"],
        "--category", skill_info["category"]
    ], check=True, cwd=REPO_ROOT)
    
    # Update metadata.json with real info
    meta_path = skill_dir / "metadata.json"
    with open(meta_path) as f:
        meta = json.load(f)
    
    meta["description"] = skill_info["desc"]
    meta["upstream"]["repo"] = skill_info["repo"]
    meta["difficulty"] = skill_info["difficulty"]
    
    with open(meta_path, "w") as f:
        json.dump(meta, f, indent=2, ensure_ascii=False)
        f.write("\n")
    
    # Update SKILL.md description
    skill_md = skill_dir / "SKILL.md"
    content = skill_md.read_text()
    content = content.replace(
        f'description: "TODO: Add description for {skill_info["name"]}"',
        f'description: "{skill_info["desc"]}"'
    )
    content = content.replace(
        'upstream:\n  repo: "https://github.com/example/tool"',
        f'upstream:\n  repo: "{skill_info["repo"]}"'
    )
    skill_md.write_text(content)
    
    print(f"✅ Created {skill_id}")

def main():
    os.chdir(REPO_ROOT)
    
    print(f"📦 Creating {len(SKILLS)} skills...\n")
    
    for skill in SKILLS:
        create_skill(skill)
    
    print(f"\n✅ All skills scaffolded!")
    print(f"\n📋 Next steps:")
    print(f"  1. Run: ./scripts/validate-skill.sh --all")
    print(f"  2. Run: ./scripts/update-catalog.sh")
    print(f"  3. Review and commit")

if __name__ == "__main__":
    main()
