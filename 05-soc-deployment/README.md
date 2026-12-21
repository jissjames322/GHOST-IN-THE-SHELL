# Phase 5 — SOC Deployment

**Status:** Planned. Wazuh has not yet been installed.

## Planned platform
- VM ID: 108
- Project name: SOC - JISS
- Intended hostname: SOC-JISS
- Network: VLAN 20 / ALLSAFE (10.0.2.0/24)
- Platform: Wazuh

## Objectives
1. Deploy Wazuh using a supported installation method.
2. Secure dashboard and administrative access.
3. Enroll CLIENT-JISS and DC-JISS agents.
4. Validate agent connectivity and event ingestion.
5. Collect relevant Windows Security events.
6. Recreate the Kerberos failure test and verify events reach Wazuh.
7. Build and tune a Wazuh detection for repeated Kerberos failures.

## Prerequisites
Review available Proxmox memory and storage. The host has approximately 15 GiB RAM and may not run all VMs simultaneously. Review pfSense VLAN and firewall configuration before enabling VLAN 10 to VLAN 20 connectivity.

Record Wazuh version, deployment method, resources, ports, TLS, agent enrollment, event sources, rules, and test evidence. Never publish dashboard credentials, enrollment secrets, API keys, or private keys.
