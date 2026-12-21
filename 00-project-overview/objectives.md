# Project Objectives and Scope

GHOST IN THE SHELL is a hands-on lab for enterprise identity security, endpoint telemetry, detection engineering, and controlled adversary simulation.

## Learning objectives
1. Build and document a repeatable virtual environment.
2. Deploy Windows Server AD DS and DNS.
3. Join and administer a Windows endpoint.
4. Configure Windows Advanced Audit Policy.
5. Correlate endpoint and domain-controller authentication events.
6. Develop and validate PowerShell detections.
7. Deploy a SOC platform and onboard endpoints.
8. Run scoped red-team simulations and evaluate blue-team detections.
9. Map relevant activity to MITRE ATT&CK and produce evidence-based reports.

## In scope
- Project Proxmox VMs and explicitly designated lab networks.
- Domain corp.ghost.test.
- DC-JISS and CLIENT-JISS.
- Future SOC-JISS and a controlled Kali connection after isolation is validated.

## Out of scope
- College, employer, home, public, or third-party production systems.
- Campus infrastructure and unrelated Proxmox guests.
- Destructive testing or exploitation outside approved lab scenarios.

## Assessment principles
A weakness is a hypothesis until verified. An alert is evidence of a detection rule firing, not proof of malicious activity. Findings must state test conditions, evidence, limitations, and remediation.
