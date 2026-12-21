# Controlled Test — Kerberos Failure Detector

## Objective
Confirm that the PowerShell detector identifies repeated Kerberos pre-authentication failures in the domain controller Security log.

## Environment
- DC-JISS: 10.0.1.5
- CLIENT-JISS: 10.0.1.10
- Lab account: jiss.user
- Event: 4771, failure code 0x18
- Threshold: 3 events within 5 minutes

## Procedure
1. Confirmed CLIENT-JISS could authenticate with the lab account.
2. Intentionally entered an incorrect password three times at the CLIENT-JISS sign-in screen.
3. Ran the detector on DC-JISS within the five-minute window.
4. Compared the output with the source events.

## Observed result

| Time (local, 21 Dec 2026) | Account | Source | Failure | Event |
|---|---|---|---|---:|
| 15:10:49 | jiss.user | ::ffff:10.0.1.10 | 0x18 | 4771 |
| 15:10:52 | jiss.user | ::ffff:10.0.1.10 | 0x18 | 4771 |
| 15:10:54 | jiss.user | ::ffff:10.0.1.10 | 0x18 | 4771 |

The script displayed the repeated Kerberos failures alert and a failure count of 3.

## Result
**Pass —** the rule matched the configured threshold in this controlled test.

## Analyst interpretation
This was intentional activity by the lab operator. It validates event collection and threshold logic only. It is not evidence of an actual brute-force attack, compromise, or Active Directory vulnerability.

## Follow-up
Test failures across different accounts and sources, correlate 4625 / 4771 / 4768, evaluate false positives, and port the use case to Wazuh after deployment.
