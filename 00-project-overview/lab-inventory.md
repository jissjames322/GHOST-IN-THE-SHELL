# Lab Inventory

| VM ID | Project name | Hostname | Operating system / role | Network | State |
|---:|---|---|---|---|---|
| 103 | DC - JISS | DC-JISS | Windows Server 2025 Standard Evaluation; AD DS and DNS | VLAN 10 | Operational |
| 102 | CLIENT - JISS | CLIENT-JISS | Windows 11 Enterprise Evaluation | VLAN 10 | Operational |
| 104 | FW - JISS | Existing pfSense VM | Firewall / routing | WAN and lab VLANs | Existing; not yet assessed |
| 108 | SOC - JISS | Planned | Wazuh | VLAN 20 | Planned |

## Hypervisor
- Proxmox VE 8.3.0.
- Intel Core i3-10105F, 4 cores / 8 threads.
- Approximately 15 GiB RAM.
- Approximately 240 GB primary storage and 1 TB HDD storage.

## Host-side red-team system
Kali Linux runs on the Windows host using Oracle VirtualBox. Its final network attachment and route into the lab have not been configured or validated. Do not bridge it directly to a production or campus network.

## Resource note
The host has limited memory. Record actual VM allocations and avoid assuming all VMs can run simultaneously.
