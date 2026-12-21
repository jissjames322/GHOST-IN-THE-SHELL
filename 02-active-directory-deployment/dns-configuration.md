# DNS Configuration and Validation

AD DS relies on DNS SRV records so clients can discover domain controllers and services.

## Zones observed
- corp.ghost.test — primary, AD-integrated, domain replication scope.
- _msdcs.corp.ghost.test — primary, AD-integrated, forest replication scope.
- Standard reverse lookup zones were also present.

## DC-JISS checks

    Get-DnsServerZone
    Get-DnsServerResourceRecord -ZoneName "corp.ghost.test"
    Resolve-DnsName "DC-JISS.corp.ghost.test" -Server 127.0.0.1
    Resolve-DnsName "_ldap._tcp.dc._msdcs.corp.ghost.test" -Type SRV -Server 127.0.0.1

The host A record resolved to 10.0.1.5. The LDAP SRV record identified dc-jiss.corp.ghost.test on port 389.

## Client checks

    Resolve-DnsName "corp.ghost.test" -Server 10.0.1.5
    Resolve-DnsName "_kerberos._tcp.dc._msdcs.corp.ghost.test" -Type SRV -Server 10.0.1.5

The client resolved the domain and located DC-JISS for Kerberos on port 88.

## DNS registration refresh
These commands were used on the domain controller:

    ipconfig /registerdns
    nltest /dsregdns
    Restart-Service Netlogon

nltest /dsregdns returned NERR_Success.

A DNS timeout during initial service startup is not enough to conclude DNS is currently broken. Validate A and SRV records, service status, and client-side resolution.
