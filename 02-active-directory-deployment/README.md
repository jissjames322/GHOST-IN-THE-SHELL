# Phase 2 — Active Directory Deployment

**Status:** Completed and verified for the single-domain-controller lab.

## Domain design
- DNS domain / forest: corp.ghost.test
- NetBIOS name: CORP
- Domain controller: DC-JISS — 10.0.1.5/24
- Domain client: CLIENT-JISS — 10.0.1.10/24
- Client DNS server: 10.0.1.5

## Build sequence
1. Install Windows Server 2025 Standard Evaluation on VM 103.
2. Rename the server DC-JISS.
3. Configure static IPv4 and local DNS.
4. Install AD DS and DNS roles.
5. Create the corp.ghost.test forest.
6. Verify AD DS, DNS, SYSVOL, NETLOGON, and DC discovery.
7. Configure CLIENT-JISS static networking and DNS.
8. Join CLIENT-JISS to the domain.
9. Create OUs and security groups.
10. Create a standard lab user and validate group membership and Kerberos tickets.

## Troubleshooting
The initial Server Manager promotion failed (event 1168 / error 1327 / 52f). Promotion then succeeded using Install-ADDSForest from PowerShell. Early DNS and DFS Replication warnings appeared during startup. Subsequent checks confirmed DNS SRV records, DC locator, DFSR service, and SYSVOL replicated-folder state 4 (Normal). Historical startup warnings are not proof of a current failure.
