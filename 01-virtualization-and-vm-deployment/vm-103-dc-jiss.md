# VM 103 — DC - JISS

- Proxmox VM ID: 103
- Proxmox display name: DC - JISS
- Windows hostname: DC-JISS
- OS: Windows Server 2025 Standard Evaluation
- IPv4: 10.0.1.5/24
- Network: ov1, VLAN tag 10 (ECORP)
- Default gateway: left blank during initial AD setup
- DNS: local DNS service / loopback

## Deployment summary
1. Installed Windows Server 2025 Standard Evaluation.
2. Set hostname to DC-JISS.
3. Installed/configured the VirtIO network driver as required.
4. Configured static IPv4 and local DNS.
5. Installed AD DS and DNS.
6. Promoted the server to a new forest named corp.ghost.test.

## Validation
- Win32_ComputerSystem confirmed hostname and domain membership.
- NTDS, DNS, Netlogon, and DFSR services were running.
- SYSVOL and NETLOGON shares existed.
- DNS A and SRV records resolved.
- nltest /dsgetdc:corp.ghost.test /force located DC-JISS.

Never publish DSRM credentials, local administrator passwords, recovery keys, or exported credentials.
