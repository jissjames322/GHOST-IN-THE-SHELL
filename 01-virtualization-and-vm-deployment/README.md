# Phase 1 — Virtualization and VM Deployment

**Status:** Core VMs deployed; screenshots and detailed hardware settings remain to be added.

## Environment
- Proxmox VE 8.3.0.
- Intel Core i3-10105F, 4 cores / 8 threads.
- Approximately 15 GiB RAM.
- Approximately 240 GB primary storage and 1 TB HDD storage.

## Network
- vmbr0: existing physical-facing bridge; upstream details intentionally omitted.
- ov1: internal Open vSwitch bridge for lab VLANs.
- VLAN 10 / ECORP: 10.0.1.0/24.
- VLAN 20 / ALLSAFE: 10.0.2.0/24.
- VLAN 30 / ATTACKLAN: 10.0.3.0/24.

## VM records
- [VM 103 — DC-JISS](vm-103-dc-jiss.md)
- [VM 102 — CLIENT-JISS](vm-102-client-jiss.md)
- VM 104 — FW-JISS is an existing pfSense VM. It was preserved; no reinstall or reset was performed.

## Validation
VMs 102 and 103 were attached to ov1 with VLAN tag 10. IP connectivity and DNS resolution were verified in Phase 2.

## To add
Redacted Proxmox screenshots and exact CPU, RAM, disk, firmware, machine, and storage settings for each VM.
