# Lab Users and Security Groups

## Global security groups
Created under ECORP → Groups:
- GG_IT_Users
- GG_HR_Users
- GG_Finance_Users
- GG_Employees

## Lab user
A standard domain user named jiss.user was created under ECORP → Users → IT and added to GG_IT_Users. It was used to test normal domain sign-in and authentication telemetry; it is not a Domain Admin account.

## Verification on DC-JISS

    Get-ADGroupMember GG_IT_Users

The output showed the lab user as a member.

## Verification on CLIENT-JISS

    whoami
    whoami /groups

The user context showed corp\jiss.user and CORP\GG_IT_Users.

## Password policy observed
At setup time, the observed default minimum password length was 7, complexity was enabled, password history count was 24, minimum age was 1 day, and maximum age was 42 days. These are recorded observations, not a recommended production baseline.

The lockout threshold was 0, meaning automatic account lockout was disabled even though duration and observation-window values were configured. Use a dedicated test account for future lockout-policy experiments.
