# AD DS Installation and Forest Promotion

## Domain parameters

| Setting | Value |
|---|---|
| Forest / domain | corp.ghost.test |
| NetBIOS name | CORP |
| Domain controller | DC-JISS |
| DNS role | Installed with AD DS |
| Global Catalog | Enabled |
| Read-only domain controller | Not enabled |

## Successful promotion command

The initial Server Manager promotion attempt failed with event 1168 and errors 1327 / 52f. The following PowerShell command then completed successfully:

    Install-ADDSForest `
        -DomainName "corp.ghost.test" `
        -DomainNetbiosName "CORP" `
        -InstallDNS `
        -CreateDnsDelegation:$false `
        -SafeModeAdministratorPassword (Read-Host "Enter DSRM password" -AsSecureString) `
        -NoRebootOnCompletion `
        -Force

The DSRM password is entered interactively as a secure string. Never put it in this repository or shell history. The command returned success and indicated that a reboot was required; the server was rebooted.

## Verification commands

    Get-CimInstance Win32_ComputerSystem | Select Name,Domain,PartOfDomain
    Get-Service NTDS,DNS,Netlogon,DFSR
    Get-SmbShare -Name SYSVOL,NETLOGON
    nltest /dsgetdc:corp.ghost.test /force

The expected results were observed: DC-JISS in corp.ghost.test, core services running, SYSVOL and NETLOGON shares present, and successful DC discovery.

## DFSR note
Early startup errors were followed by successful DFSR configuration polling and Event 4602 indicating SYSVOL initialization. The SYSVOL replicated-folder state was 4 (Normal). Do not attempt SYSVOL authoritative restore or database repair based only on historical startup events.
