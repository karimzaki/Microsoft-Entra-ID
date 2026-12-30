# Identity readiness and hunting queries

> Seven queries to run before you enforce a new sign-in rule.

## In plain words

Before you block something, find out who uses it. These seven queries answer that question from your own sign-in logs. For example: who still uses old mail protocols, and which sign-ins are not covered by any rule. They only read data. Paste them into the Logs page of Microsoft Sentinel.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| Conditional Access | Rules in Entra ID that decide who can sign in, from where and with what proof |
| PIM | Privileged Identity Management: administrator rights only when needed and for a limited time |
| Report-only | The rule records what it would do, but does not block |

</details>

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
