# VM 102 — CLIENT - JISS

- Proxmox VM ID: 102
- Proxmox display name: CLIENT - JISS
- Windows hostname: CLIENT-JISS
- OS: Windows 11 Enterprise Evaluation (25H2; build 26200.6584 at setup)
- IPv4: 10.0.1.10/24
- DNS: 10.0.1.5 (DC-JISS)
- Default gateway: left blank during initial domain setup
- Network: ov1, VLAN tag 10 (ECORP)

## Deployment summary
1. Installed Windows 11 Enterprise Evaluation.
2. Renamed the computer CLIENT-JISS.
3. Installed the Red Hat VirtIO Ethernet driver from the VirtIO ISO, under NetKVM\w11\amd64.
4. Configured static IPv4 and DNS.
5. Verified domain and Kerberos SRV resolution.
6. Joined corp.ghost.test and rebooted.
7. Signed in using the lab domain account CORP\jiss.user.

## Validation
Win32_ComputerSystem showed CLIENT-JISS, domain corp.ghost.test, and PartOfDomain=True. DNS resolved the domain and Kerberos SRV record to DC-JISS. whoami returned corp\jiss.user after domain sign-in.
