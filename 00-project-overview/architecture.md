# Lab Architecture

![[image_775b2702.jpg]]

Proxmox hosts the core virtual infrastructure. Windows Server 2025 VM 103 provides Active Directory Domain Services and DNS for corp.ghost.test. Windows 11 VM 102 is joined to the domain and generates endpoint authentication telemetry.

An existing pfSense VM (104) is reserved for lab routing and segmentation. A SOC VM (108) is planned for Wazuh. Kali Linux currently runs on the Windows host through VirtualBox; its controlled connection to the lab is a future task.

## System roles

| System      | Role                                 | State                                        |
| ----------- | ------------------------------------ | -------------------------------------------- |
| DC-JISS     | Domain controller, DNS, Kerberos KDC | Operational                                  |
| CLIENT-JISS | Domain-joined Windows endpoint       | Operational                                  |
| FW-JISS     | pfSense routing and segmentation     | Existing; policy review pending              |
| SOC-JISS    | Wazuh SOC                            | Planned                                      |
| Kali Linux  | Red-team workstation                 | Host VirtualBox VM; lab connectivity pending |
|             |                                      |                                              |

# pfSense configurations

![[h.png]]

## Intended telemetry flow
1. CLIENT-JISS authenticates to DC-JISS.
2. DC-JISS records domain authentication and account events.
3. CLIENT-JISS records local logon events.
4. Wazuh will collect selected telemetry after deployment.
5. Controlled Kali activity will be introduced only after network boundaries are reviewed.
6. Blue-team detections will be tested against documented activity.

## Current limitations
Firewall rules and inter-VLAN reachability have not been audited end-to-end. Wazuh is not deployed. Kali-to-lab connectivity is not established. The PowerShell detector is a local proof of concept, not a production SOC pipeline.
