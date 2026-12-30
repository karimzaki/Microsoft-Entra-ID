# Privileged access audit

> How to reduce the number of powerful accounts without stopping anyone's work.

## In plain words

An administrator account can change or delete almost everything. Over time, too many people receive that power and keep it. This guide shows how to list who has it, ask each person what they really need, and move them to a smaller role. It also covers the two emergency accounts that every organization needs.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| Conditional Access | Rules in Entra ID that decide who can sign in, from where and with what proof |
| MFA | Multifactor authentication: a second proof besides the password |
| PIM | Privileged Identity Management: administrator rights only when needed and for a limited time |

</details>

## The problem

Role audits often end as a list of names. Nothing changes, because nobody asked the holders what they do. This method produces decisions.

## Audit method

| Step | Output |
|---|---|
| 1. Export | [Get-EntraRoleAudit.ps1](../scripts/Get-EntraRoleAudit.ps1): active and eligible assignments, sync state, sign-in state |
| 2. Rank | Order by impact, then by number of roles held |
| 3. Ask | One question per holder: *which task fails without this role?* |
| 4. Replace | Smallest built-in role, scoped where possible |
| 5. Convert | Standing to eligible in PIM, with approval for the highest roles |
| 6. Prove | Repeat the export and keep both files as evidence |

## Priority findings

| Finding | Why it matters | Target |
|---|---|---|
| Service account with Global Administrator | No MFA, no person, full control | Workload identity with exact permissions |
| Synchronized account with an Entra role | An on-premises compromise reaches the cloud | Cloud-only admin account |
| Five or more Global Administrators | Microsoft recommends fewer than five | Specific admin roles |
| More than ten privileged assignments | Microsoft recommends fewer than ten | Remove or make eligible |
| Global Reader given for convenience | Reads widely across services | Security Reader or a service reader role |
| One person with many roles | Combined power nobody approved | PIM for Groups with one reviewed bundle |

## Emergency access

- Two cloud-only accounts on the `onmicrosoft.com` domain, permanently active as Global Administrator.
- A passkey (FIDO2) or certificate on each, different from daily admin methods. Mandatory MFA applies to them too.
- Keys in separate safes. Test every 90 days.
- Excluded from blocking Conditional Access policies, and [alerted on every use](../identity-protection/hunting/emergency-account-activity.kql).

## Message to role holders

> We are reviewing administrative roles to reduce risk. You currently hold **[role]**. Please reply by **[date]** with the tasks you perform using it. We will match you to a role that covers them, and you can request elevation when needed. If we do not hear from you, we will move the role to on-demand activation.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:05 and SE:08; Operational Excellence |
| Cloud Adoption Framework | Govern and Secure |
| Zero Trust | Least privilege |
| Microsoft cloud security benchmark | Privileged Access (PA) |
| ISO/IEC 27001:2022 Annex A | A.5.18, A.8.2 |

## References

- [Entra role best practices](https://learn.microsoft.com/entra/identity/role-based-access-control/best-practices)
- [Emergency access accounts](https://learn.microsoft.com/entra/identity/role-based-access-control/security-emergency-access)
- [Privileged Identity Management](https://learn.microsoft.com/entra/id-governance/privileged-identity-management/pim-configure)

[Repository home](../README.md)
