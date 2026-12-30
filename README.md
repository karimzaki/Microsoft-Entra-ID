# Microsoft Entra ID: identity as the control plane

> Control who can sign in to Microsoft 365, and prove that the controls work.

Microsoft Entra ID checks every sign-in to Microsoft 365 and Azure. If an attacker can sign in as your user, a firewall does not help. This repository has the sign-in rules, checks and scripts I use to protect identities, mostly in companies that also have Active Directory in their own offices. Many of the guides start with something that went wrong in real work.

## Start here

1. Read the [Conditional Access baseline](conditional-access/README.md) and the [traps](conditional-access/traps.md).
2. Run the [readiness queries](identity-protection/hunting/README.md) before enforcing anything.
3. Audit [privileged roles](privileged-access/README.md).
4. If you run hybrid identity, read [what does not synchronize](hybrid-identity/README.md).

## What is inside

| Area | What you get |
|---|---|
| [Conditional Access](conditional-access/README.md) | Ten report-only policies as JSON, naming standard, rollout gates |
| [Conditional Access traps](conditional-access/traps.md) | Failure patterns that look like working policies |
| [Identity Protection](identity-protection/README.md) | Risk policies, Smart Lockout, and how banned password scoring works |
| [Readiness and hunting KQL](identity-protection/hunting/README.md) | Seven queries for policy gaps, legacy use and privileged change |
| [Hybrid identity](hybrid-identity/README.md) | Password hash sync behavior and a safe reset design |
| [Cross-tenant access](hybrid-identity/cross-tenant-access.md) | Synchronization, federation and guest policy lessons |
| [Privileged access](privileged-access/README.md) | Role audit method and emergency access |
| [Scripts](scripts/README.md) | Baseline import, role audit and password sync check |

## How the content is built

1. **Problem first.** Each guide starts from a situation met in real delivery work, with every identifying detail removed.
2. **Decision, then configuration.** The reason for a control comes before the setting.
3. **Safe rollout.** Report-only or audit mode, a pilot, a success test and a way back.
4. **Framework check.** Designs are reviewed against the Well-Architected Framework (WAF), Cloud Adoption Framework (CAF), Zero Trust and the Microsoft cloud security benchmark. The method is in [Security-Architecture](https://github.com/karimzaki/Security-Architecture).

**Validation status (December 2026):** KQL passes the Kusto parser against columns published on Microsoft Learn, and PowerShell passes the PowerShell 7 parser. Nothing here has been run against your tenant. Test it before production.

**Privacy:** no customer names, users, devices, addresses, tenant IDs or evidence. Values in `<ANGLE_BRACKETS>` are placeholders.

## Related repositories

| Repository | Focus |
|---|---|
| [isoc](https://github.com/karimzaki/isoc) | SOC runbooks, hunting and anonymized cases |
| [Microsoft-Intune](https://github.com/karimzaki/Microsoft-Intune) | Device hardening, remediations and BYOD |
| [Active-Directory](https://github.com/karimzaki/Active-Directory) | AD hardening and domain controller modernization |
| [Microsoft-Sentinel](https://github.com/karimzaki/Microsoft-Sentinel) | Analytics rules, cost and coverage |
| [Microsoft-Defender-XDR](https://github.com/karimzaki/Microsoft-Defender-XDR) | Exposure, custom detections and XDR operations |
| [Microsoft-Purview](https://github.com/karimzaki/Microsoft-Purview) | Labels, DLP and Endpoint DLP |
| [exchangeonline](https://github.com/karimzaki/exchangeonline) | Mail security and migrations |
| [Security-Automation](https://github.com/karimzaki/Security-Automation) | Safe automation patterns and scripts |
| [Security-Architecture](https://github.com/karimzaki/Security-Architecture) | Framework model, decisions and field lessons |

## Author

**Karim Zaki**, Microsoft security architect. I design and run Microsoft security for hybrid environments. These are my working notes, written so another engineer can use them.

Views are my own. Microsoft product names belong to Microsoft.
