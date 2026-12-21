# Static IP and DNS Configuration

## DC-JISS
Configure the lab Ethernet adapter:
- IPv4: 10.0.1.5
- Prefix length: 24 (255.255.255.0)
- Default gateway: blank during initial AD setup
- Preferred DNS: 127.0.0.1

Verification:

    Get-NetIPConfiguration
    Get-DnsClientServerAddress -AddressFamily IPv4

## CLIENT-JISS
Configure the lab Ethernet adapter:
- IPv4: 10.0.1.10
- Prefix length: 24
- Default gateway: blank during initial domain setup
- Preferred DNS: 10.0.1.5

Verify:

    Get-NetIPConfiguration
    Get-DnsClientServerAddress -AddressFamily IPv4
    Test-Connection 10.0.1.5 -Count 4
    Resolve-DnsName corp.ghost.test -Server 10.0.1.5

Active Directory clients must use the domain DNS service to locate domain controllers. Do not configure a public DNS resolver as the client's preferred DNS server for this lab. Gateway and routing configuration are deferred until the firewall path is reviewed.
