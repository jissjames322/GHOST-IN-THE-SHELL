# Detection Logic — Repeated Kerberos Pre-authentication Failures

## Objective
Identify repeated Event ID 4771 failures for the same account and source address over a short time window.

| Parameter | Value | Purpose |
|---|---:|---|
| Event ID | 4771 | Kerberos pre-authentication failure |
| Failure code | 0x18 | Invalid pre-authentication data |
| Time window | 5 minutes | Events considered |
| Threshold | 3 | Minimum events in a group |

## How the script works
1. **Set the time window.** (Get-Date).AddMinutes(-5) calculates the timestamp five minutes before now.
2. **Read the Security log.** Get-WinEvent retrieves Event ID 4771 records from that window.
3. **Read event XML.** The script converts each event to XML and creates a lookup table of field names and values.
4. **Filter the failure code.** Only Status 0x18 records are retained.
5. **Create readable records.** It keeps time, account, source IP, failure code, and event ID.
6. **Group related failures.** Group-Object Account,SourceIP groups records from the same account and source.
7. **Apply the threshold.** Groups with three or more records are displayed as alerts.

## Limitations
- Runs locally on DC-JISS and examines only the previous five minutes.
- No scheduling, notification, allowlist, or baseline.
- Does not correlate endpoint 4625 events automatically.
- Cannot distinguish repeated user error from malicious activity.
- Does not lock accounts or block source addresses.
- Future work: normalize IPv4-mapped IPv6 addresses, tune thresholds, and forward structured events to Wazuh.
