# Phase 7 — Blue-Team Detection and Response

**Status:** Local Windows event investigation completed; centralized SOC workflow pending Wazuh deployment.

## Current capabilities
- Query Security events on DC-JISS with Get-WinEvent.
- Inspect endpoint logon failures on CLIENT-JISS.
- Correlate client Event ID 4625 with domain-controller Event ID 4771.
- Distinguish Kerberos pre-authentication failures from NTLM validation events.
- Run a PowerShell threshold detector for repeated 4771 failures.

## Planned capabilities
- Centralized Windows event collection through Wazuh agents.
- Alert triage with account, source, host, event code, and time context.
- MITRE ATT&CK mapping where appropriate.
- Documented response actions and recovery checks.
- False-positive analysis and detection tuning.

Every case should state what happened, when, which account and systems were involved, what evidence supports the conclusion, what remains unknown, and what action is justified. An alert is not automatically confirmed compromise.
