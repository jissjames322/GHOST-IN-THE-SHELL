# GHOST IN THE SHELL

A practical Red Team vs Blue Team cybersecurity lab using Proxmox, Windows Server Active Directory, a Windows client, Kali Linux, and a planned Wazuh SOC.

**Status:** Active development. Active Directory, the domain client, Windows auditing, and the first PowerShell Kerberos-failure detector are operational. Wazuh and controlled red-team exercises are planned.

## Objectives
- Build and document a segmented virtual lab.
- Deploy AD DS and DNS.
- Generate and investigate Windows security telemetry.
- Build explainable detections and validate them with controlled tests.
- Integrate a SIEM and conduct authorized red/blue/purple-team exercises.
- Document evidence, limitations, and remediation.

## Current status

| Component | State | Detail |
|---|---|---|
| Proxmox | Deployed | VE 8.3.0 |
| VM 103 — DC-JISS | Operational | Windows Server 2025 Evaluation, AD DS and DNS |
| VM 102 — CLIENT-JISS | Operational | Windows 11 Enterprise Evaluation, domain joined |
| VM 104 — FW-JISS | Existing | pfSense; firewall isolation not yet assessed |
| Domain | Operational | corp.ghost.test / CORP |
| Windows auditing | Configured | Selected account and logon audit policies |
| Kerberos detector | Tested | Event 4771, status 0x18, 3 events in 5 minutes |
| VM 108 — SOC-JISS | Planned | Wazuh |
| Kali | Host VM | VirtualBox; lab connectivity pending |

## Documentation
- [Objectives](00-project-overview/objectives.md)
- [Architecture](00-project-overview/architecture.md)
- [Network topology](00-project-overview/network-topology.md)
- [Lab inventory](00-project-overview/lab-inventory.md)
- [Phase 1 — Virtualization](01-virtualization-and-vm-deployment/README.md)
- [Phase 2 — Active Directory](02-active-directory-deployment/README.md)
- [Phase 3 — Windows auditing](03-windows-security-auditing/README.md)
- [Phase 4 — Detection engineering](04-detection-engineering/README.md)
- [Phase 5 — SOC deployment](05-soc-deployment/README.md)
- [Phase 6 — Red-team operations](06-red-team-operations/README.md)
- [Phase 7 — Blue-team operations](07-blue-team-detection-and-response/README.md)
- [Phase 8 — Purple-team exercises](08-purple-team-exercises/README.md)
- [Phase 9 — Final assessment](09-final-assessment-and-documentation/README.md)

## Safety
Testing is restricted to systems owned by this project or explicitly authorized for testing. Do not scan or test campus, employer, public, or third-party systems. The VLAN design is documented, but firewall rules and end-to-end isolation have not yet been independently validated.

Never commit passwords, DSRM credentials, API tokens, private keys, password hashes, credential exports, browser cookies, or unredacted sensitive logs. Review screenshots for secrets, public IPs, personal data, and unrelated infrastructure.

## First detection milestone
Three intentional failed Kerberos pre-authentication attempts were generated for the lab account from CLIENT-JISS. The detector identified three Event ID 4771 records with failure code 0x18 from 10.0.1.10 within five minutes. This validates the rule against the controlled test data; it does not prove a real brute-force attack or an Active Directory vulnerability.
