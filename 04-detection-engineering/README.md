# Phase 4 — Detection Engineering

**Status:** First custom PowerShell detection rule implemented and tested successfully.

## Use case
Detect repeated Kerberos pre-authentication failures for the same account and source address.
- Event ID: 4771
- Failure code: 0x18
- Window: 5 minutes
- Threshold: 3 failures

## Files
- [Detection logic](kerberos-failure-detection/detection-logic.md)
- [PowerShell detector](kerberos-failure-detection/detect-kerberos-failures.ps1)
- [Controlled test results](kerberos-failure-detection/test-results.md)

This is a local detector that reads the domain controller Security log. It is not a SIEM correlation rule, does not lock accounts, and does not prove brute-force activity.
