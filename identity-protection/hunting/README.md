# Identity readiness and hunting queries

> Measure first. A policy decision without sign-in data is a guess.

Run these in Microsoft Sentinel. They are read-only.

| Query | Purpose | Tables |
|---|---|---|
| [report-only-impact](report-only-impact.kql) | Shows who a report-only policy would block or challenge. | SigninLogs |
| [signins-without-policy](signins-without-policy.kql) | Finds successful sign-ins that no Conditional Access policy covered. | SigninLogs |
| [legacy-authentication-usage](legacy-authentication-usage.kql) | Lists legacy clients to fix before enforcing CA002. | SigninLogs, AADNonInteractiveUserSignInLogs |
| [device-code-flow-usage](device-code-flow-usage.kql) | Inventories device code flow before enforcing CA003. | SigninLogs |
| [emergency-account-activity](emergency-account-activity.kql) | Alerts on any use of an emergency access account. | SigninLogs |
| [privileged-role-changes](privileged-role-changes.kql) | Tracks additions to Entra roles, inside and outside PIM. | AuditLogs |
| [admin-tools-by-standard-users](admin-tools-by-standard-users.kql) | Finds Azure CLI and PowerShell use by accounts that may not need it. | SigninLogs |

Incident investigation queries, such as password spray and compromised identity, live only in [isoc](https://github.com/karimzaki/isoc) so each query has one home.

[Repository home](../../README.md)
