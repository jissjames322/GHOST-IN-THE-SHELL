# Kerberos Monitoring Workflow

## Query successful Kerberos activity on DC-JISS

    Get-WinEvent -FilterHashtable @{
        LogName = 'Security'
        Id = 4768,4769
        StartTime = (Get-Date).AddMinutes(-15)
    } | Select-Object TimeCreated,Id,ProviderName,Message | Format-List

## Query failed pre-authentication for the lab account

    Get-WinEvent -FilterHashtable @{
        LogName = 'Security'
        Id = 4771
        StartTime = (Get-Date).AddHours(-2)
    } | Where-Object { $_.Message -match 'jiss\.user' } |
        Select-Object TimeCreated,Id,Message | Format-List

## Correlate endpoint failures
On CLIENT-JISS, inspect Event ID 4625. During the controlled wrong-password test, the endpoint recorded status 0xC000006D and substatus 0xC000006A. DC-JISS recorded matching Event ID 4771 entries with failure code 0x18 and client address ::ffff:10.0.1.10.

A targeted search for Event ID 4776 for that account and time window returned no matching records. This is consistent with the tested attempts using Kerberos rather than NTLM; it does not prove NTLM is never used elsewhere.

## Analyst workflow
1. Establish the time window and timezone.
2. Filter by event ID and account.
3. Extract source address and result/failure code.
4. Correlate endpoint and domain-controller records.
5. Check whether the activity was expected and authorized.
6. Record limitations before assigning severity.
