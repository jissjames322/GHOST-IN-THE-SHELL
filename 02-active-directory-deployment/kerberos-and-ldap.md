# Kerberos and LDAP — Lab Notes

## LDAP
LDAP is a directory access protocol. Active Directory clients and applications use it to query directory objects such as users, computers, groups, and attributes.
- LDAP: TCP 389
- LDAPS: TCP 636 when configured with suitable certificates

## Kerberos
Kerberos is a ticket-based authentication protocol. In this domain, DC-JISS hosts the Key Distribution Center (KDC).

Simplified flow:
1. The client authenticates to the KDC and requests a Ticket-Granting Ticket (TGT).
2. The client uses the TGT to request a service ticket.
3. The client presents the service ticket to the service.
4. The service validates the ticket; authorization is evaluated separately.

A password is not repeatedly sent to every service during the normal Kerberos ticket exchange.
- Kerberos: TCP/UDP 88
- LDAP: TCP/UDP 389

## Observed evidence
On CLIENT-JISS, klist showed a TGT for CORP.GHOST.TEST and service tickets including CIFS and LDAP services on DC-JISS. The observed encryption type included AES-256-CTS-HMAC-SHA1-96 (0x12).

## Related Security events
- 4768 — Kerberos TGT requested.
- 4769 — Kerberos service ticket requested.
- 4771 — Kerberos pre-authentication failed.
- 4776 — NTLM credential validation.

A failed Windows sign-in does not automatically mean Kerberos was used. Correlate endpoint and domain-controller events to identify the authentication path.
