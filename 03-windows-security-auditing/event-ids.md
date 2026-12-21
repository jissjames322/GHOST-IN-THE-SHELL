# Windows Authentication Event Reference

| Event ID | Meaning | Useful interpretation |
|---:|---|---|
| 4624 | Successful logon | Account, logon type, source, authentication package |
| 4625 | Failed logon | Status, substatus, logon type, source |
| 4768 | Kerberos TGT requested | Account, client address, result, encryption type |
| 4769 | Kerberos service ticket requested | Account, service, client address, failure code |
| 4771 | Kerberos pre-authentication failed | Account, client address, failure code |
| 4776 | NTLM credential validation | Account, workstation, error code |
| 4720 | User account created | Target account and subject |
| 4722 | User account enabled | Target account and subject |
| 4723 / 4724 | Password change / reset attempt | Target account and subject |
| 4728 / 4729 | Global security group member added / removed | Group and member |
| 4732 / 4733 | Local security group member added / removed | Group and member |
| 4740 | User account locked out | Target account and caller computer |

## Values observed
- Kerberos 4771 failure code 0x18: invalid pre-authentication data; commonly associated with an incorrect password.
- Kerberos 4768 / 4769 result 0x0: successful request.
- Ticket encryption type 0x12: AES-256-CTS-HMAC-SHA1-96.
- NTSTATUS 0xC000006D: logon failure.
- NTSTATUS substatus 0xC000006A: incorrect password.
- NTSTATUS substatus 0xC0000064: user name does not exist.

Interpret codes in event context and against the relevant Windows version. A single event rarely establishes malicious intent.
