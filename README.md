# Microsoft Intune, Windows Autopilot & Defender Endpoint Suite (MD-102)

Production endpoint management baseline covering **Windows Autopilot**, **Windows 11 MDM Compliance**, **Silent BitLocker XTS-AES-256 Encryption**, **Windows Update for Business (3 Deployment Rings)**, **Defender for Endpoint ASR Rules**, **iOS/Android MAM App Protection**, **Microsoft Purview DLP**, and **Proactive Remediations**.

## Reference Architecture

![Intune Endpoint Architecture](docs/images/architecture.png)

## Implementation Workflow

![Intune Rollout Flow](docs/images/deployment-flow.png)

## Quick Start

```powershell
# Capture 4K Autopilot hardware hash on a fresh corporate workstation
./intune/autopilot/Get-AutopilotHardwareHashBulk.ps1 -GroupTag "EGY-CORP-WIN11" -OutputCsv "C:\Temp\AutopilotHashes.csv"
```

Upload `Detect-BitLockerEscrow.ps1` / `Remediate-BitLockerEscrow.ps1` and `Detect-LocalAdminDrift.ps1` / `Remediate-LocalAdminDrift.ps1` to **Intune -> Devices -> Scripts and remediations** to automatically heal BitLocker Entra ID escrow gaps and unauthorized local administrators.


## Practical Notes

- Assign Windows Update Rings into Pilot (0d deferral), Broad (7d), and Critical-Ops (14d) groups; never mix Autopilot ESP blocking apps with Win32 apps that force an immediate reboot.

## Real-World Enterprise Context (Saudi Arabia & Egypt)

Modern Windows 11 & BYOD endpoint lifecycle management via Microsoft Intune for distributed teams in Riyadh and Cairo: Windows Autopilot zero-touch provisioning, BitLocker encryption, 3-ring Windows Updates, BYOD MAM, Defender ASR, and Proactive Remediations.

## Prerequisites & Target Environment

| Requirement | Specification |
|---|---|
| **Licenses** | Microsoft Intune Plan 1 / M365 E3/E5 + Entra ID P1/P2 |
| **Enrollment** | Hardware hashes uploaded to Autopilot + MDM auto-enrollment scope configured |
| **Tooling** | PowerShell 7+ (`Microsoft.Graph.DeviceManagement`), Intune Admin Center |
| **Ports** | TCP 443 outbound to Intune, Autopilot, Windows Update, and Delivery Optimization |

## Quick-Start Implementation Steps

1. **Clone & Review Parameters:**
   ```bash
   git clone https://github.com/Eng-WaleedHassan/intune-autopilot-mdm-mam-baseline.git
   cd intune-autopilot-mdm-mam-baseline
   ```
2. **Run PowerShell Automation & Compliance Audits:**
   ```powershell
   .\intune\autopilot\Get-AutopilotHardwareHashBulk.ps1
   .\intune\remediations\Detect-BitLockerEscrow.ps1
   .\intune\remediations\Detect-LocalAdminDrift.ps1
   ```
3. **Import Policies, Queries & Dashboards:**
   Import `intune/autopilot/autopilot-user-driven-profile.json`, `intune/policies/compliance-windows11-corporate.json` into Microsoft Sentinel / Defender XDR / Entra ID / Intune / Grafana and validate in Report-Only / Audit mode before enforcement.

## Post-Deployment Verification Commands

```bash
dsregcmd /status  # Verify AzureAdJoined: YES and MDMUrl populated
manage-bde -status C:  # Verify BitLocker XTS-AES 256 & recovery key escrowed to Entra
Verify Proactive Remediation detection/remediation status in Intune Reports
```

## KSA & Egypt Multi-Site Topology & IP Plan

![intune-autopilot-mdm-mam-baseline Topology](docs/images/topology-and-matrix.png)

## Enterprise IP Addressing & VLAN Allocation Plan (KSA & Egypt)

| Site / Segment | Subnet / CIDR | VLAN | Purpose & Security Zone |
|---|---|---|---|
| **Riyadh HQ — Core Servers & AD** | `10.10.10.0/24` | VLAN 10 | Domain Controllers, AD CS PKI, DNS/DHCP, Management |
| **Riyadh HQ — ERP & App Tier** | `10.10.20.0/24` | VLAN 20 | SQL Always On, VMware vCenter, ERP/SharePoint/RDS |
| **Riyadh HQ — Backup & Storage** | `10.10.30.0/24` | VLAN 30 | Veeam v12 Hardened Linux Immutable Repo, iSCSI/vSAN |
| **Cairo Operations / DR Site** | `10.20.10.0/24` | VLAN 10 | Cairo Local DC, Branch File Sync, Secondary Firewall |
| **Regional Branches (Jeddah/Dammam/Alex)** | `10.30.0.0/16` | VLAN 40 | Branch Users, POS/Kiosk, Branch Switching & Wi-Fi |
| **Azure UAE North Hub & Spokes** | `10.100.0.0/16` | Cloud VNet | GatewaySubnet, Azure Firewall, Private Endpoints, AVD |
| **Isolated OT / Medical IoT / Quarantine** | `10.90.0.0/24` | VLAN 90/999 | Zero-Trust Isolated Zone (No Direct Internet Egress) |


## Notion Workspace Integration

Import the bundled `notion/` folder (`notion/Notion-Project-Hub.md` + `notion/implementation-tasks.csv`) directly into **Notion** (*Settings → Import → Markdown & CSV*) for an interactive project hub and task board.

## Author, Services & Direct Contact

**Waleed Abdel Wanis Hassan Hassanin** — *Senior IT Infrastructure & Systems Engineer | Founder of ServaSpace*  
12+ years of hands-on enterprise experience across **Saudi Arabia (Riyadh — Council of Cooperative Societies, 2015–2024; Al Sabiqat Technical Consultant, 2024–Present)** and **Egypt (Cairo — Independent Senior Consultant & Founder of ServaSpace)**.

- **Personal CV & Portfolio Website:** [https://waleedhassan.servaspace.com](https://waleedhassan.servaspace.com) *(Official ATS Executive CV & PDF)*
- **Enterprise IT & Cloud Services:** [https://servaspace.com](https://servaspace.com)
- **WhatsApp (Primary):** [+20 103 7777 823](https://wa.me/201037777823)
- **WhatsApp (Secondary):** [+20 155 44 82 882](https://wa.me/201554482882)
- **LinkedIn:** [https://www.linkedin.com/in/Eng-WaleedHassan](https://www.linkedin.com/in/Eng-WaleedHassan)
- **GitHub:** [https://github.com/Eng-WaleedHassan](https://github.com/Eng-WaleedHassan)
- **Email:** [eng.waleedhassan12@gmail.com](mailto:eng.waleedhassan12@gmail.com)
- **Certifications:** Fortinet NSE 4 FortiOS (2026) | Microsoft SC-300, AZ-104, MD-102 (2026) | Cisco CCNP Enterprise | MCSE (Cloud, Productivity, SharePoint, Server) | MCSA | Veeam & VMware Enterprise Specialist
