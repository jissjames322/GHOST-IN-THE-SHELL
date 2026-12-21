# Joining CLIENT-JISS to the Domain

## Prerequisites
- DC-JISS operational at 10.0.1.5.
- CLIENT-JISS configured at 10.0.1.10/24.
- CLIENT-JISS DNS points to 10.0.1.5.
- Domain and Kerberos SRV records resolve successfully.

## GUI procedure
1. Open Run and execute sysdm.cpl.
2. Open Computer Name and select Change.
3. Select Domain and enter corp.ghost.test.
4. Provide authorized domain credentials (the lab used CORP\Administrator).
5. Confirm the domain welcome message.
6. Restart CLIENT-JISS.

## Verify
Run:

    Get-CimInstance Win32_ComputerSystem | Select Name,Domain,PartOfDomain

Expected: CLIENT-JISS, corp.ghost.test, True.

After signing in with the lab domain user:

    whoami
    whoami /groups
    klist

The observed sign-in identity was corp\jiss.user; the token included CORP\GG_IT_Users. Kerberos tickets included a TGT and service tickets for domain services.
