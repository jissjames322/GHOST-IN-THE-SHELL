# Phase 3 — Windows Security Auditing

**Status:** Advanced Audit Policy configured on DC-JISS and validated with auditpol.

## Configuration path
On DC-JISS: gpedit.msc → Computer Configuration → Windows Settings → Security Settings → Advanced Audit Policy Configuration → System Audit Policies.

## Enabled subcategories

| Category | Subcategory | Setting |
|---|---|---|
| Account Logon | Audit Kerberos Authentication Service | Success, Failure |
| Account Logon | Audit Kerberos Service Ticket Operations | Success, Failure |
| Account Logon | Audit Credential Validation | Success, Failure |
| Account Management | Audit User Account Management | Success, Failure |
| Account Management | Audit Security Group Management | Success, Failure |
| Account Management | Audit Computer Account Management | Success, Failure |
| Logon/Logoff | Audit Logon | Success, Failure |
| Logon/Logoff | Audit Logoff | Success |
| Logon/Logoff | Audit Account Lockout | Failure |
| Logon/Logoff | Audit Special Logon | Success |

## Apply and verify

    gpupdate /force
    auditpol /get /category:*

The expected subcategories showed the configured Success and Failure settings. Other categories were intentionally left unaudited at this stage.

See [event-ids.md](event-ids.md) and [kerberos-monitoring.md](kerberos-monitoring.md).
