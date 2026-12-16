# Ravan-Recon — Automated Reconnaissance & Security Tooling Suite

<p align="center">
  <img src="https://img.shields.io/badge/Maintained-Yes-2ea44f.svg" alt="Maintained" />
  <img src="https://img.shields.io/badge/License-MIT-blue.svg" alt="License" />
  <img src="https://img.shields.io/badge/Platform-Kali%20%7C%20Ubuntu-red.svg" alt="Platform" />
</p>

**Ravan-Recon** is an automated reconnaissance environment bootstrapper for **Security Researchers** and **Bug Bounty Hunters**. It provisions core system dependencies, Go-based recon utilities, and curated wordlists/scanners in a reproducible `~/tools` workspace.

---

## Included Tooling

| Category | Tools |
| :--- | :--- |
| **Subdomain & DNS** | `Sublist3r`, `massdns` |
| **HTTP & Content Discovery** | `httprobe`, `dirsearch`, `waybackurls`, `unfurl` |
| **Vulnerability Assessment** | `sqlmap` |
| **Wordlists** | `SecLists` |

---

## Quick Start

```bash
git clone https://github.com/RedTeamClub/Ravan-Recon.git
cd Ravan-Recon
chmod +x install.sh
./install.sh
```

---

## Disclaimer

This repository is intended **exclusively for educational research and authorized security assessments**. Always obtain explicit written permission before testing any target.

---

Maintained by **Jeet Chaudhary**
