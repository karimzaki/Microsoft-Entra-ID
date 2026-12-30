# Microsoft Entra ID

Microsoft Entra ID checks every sign-in to Microsoft 365 and Azure. If an attacker can sign in as your user, a firewall does not help. This repository has the sign-in rules, checks and scripts I use to protect identities, mostly in companies that also have Active Directory in their own offices. Many of the guides start with a common mistake and show how to fix it.

## Portfolio and publishing

- [Project and concept showcase](portfolio/README.md) — curated project briefs, WordPress article outlines and LinkedIn descriptions.
- [Master portfolio catalog](https://github.com/karimzaki/Security-Architecture/blob/main/portfolio/catalog.md) — cross-repository project index and publication workflow.

Technical resources remain the source of truth. Portfolio entries are drafts for review, not claims of public release or production validation.

## Where to start

1. Read the [Conditional Access baseline](conditional-access/README.md) and the [traps](conditional-access/traps.md).
2. Run the [readiness queries](identity-protection/hunting/README.md) before enforcing anything.
3. Audit [privileged roles](privileged-access/README.md).
4. If you run hybrid identity, read [what does not synchronize](hybrid-identity/README.md).

## Contents

| Area | What is there |
|---|---|
| [Conditional Access](conditional-access/README.md) | Ten report-only policies as JSON, naming standard, rollout gates |
| [Conditional Access traps](conditional-access/traps.md) | Failure patterns that look like working policies |
| [Identity Protection](identity-protection/README.md) | Risk policies, Smart Lockout, and how banned password scoring works |
| [Readiness and hunting KQL](identity-protection/hunting/README.md) | Seven queries for policy gaps, legacy use and privileged change |
| [Hybrid identity](hybrid-identity/README.md) | Password hash sync behavior and a safe reset design |
| [Cross-tenant access](hybrid-identity/cross-tenant-access.md) | Synchronization, federation and guest policy lessons |
| [Privileged access](privileged-access/README.md) | Role audit method and emergency access |
| [Scripts](scripts/README.md) | Baseline import, role audit and password sync check |

## Before you use it

Replace the values in `<ANGLE_BRACKETS>` with your own and try everything in a test environment first. The queries are checked with Microsoft's KQL parser and the scripts with the PowerShell parser (December 2026), but they have not been run in your tenant.

I write these guides from my experience with Microsoft security. The examples are general and do not describe a specific organization. I also check designs against the Well-Architected Framework, the Cloud Adoption Framework, Zero Trust and the Microsoft cloud security benchmark; [Security-Architecture](https://github.com/karimzaki/Security-Architecture) explains how.

## My other repositories

| Repository | Subject |
|---|---|
| [isoc](https://github.com/karimzaki/isoc) | SOC runbooks, hunting and practical scenarios |
| [Microsoft-Intune](https://github.com/karimzaki/Microsoft-Intune) | Device hardening, remediations and BYOD |
| [Active-Directory](https://github.com/karimzaki/Active-Directory) | AD hardening and domain controller modernization |
| [Microsoft-Sentinel](https://github.com/karimzaki/Microsoft-Sentinel) | Analytics rules, cost and coverage |
| [Microsoft-Defender-XDR](https://github.com/karimzaki/Microsoft-Defender-XDR) | Exposure, custom detections and XDR operations |
| [Microsoft-Purview](https://github.com/karimzaki/Microsoft-Purview) | Labels, DLP and Endpoint DLP |
| [exchangeonline](https://github.com/karimzaki/exchangeonline) | Mail security and migrations |
| [Security-Automation](https://github.com/karimzaki/Security-Automation) | Safe automation patterns and scripts |
| [Security-Architecture](https://github.com/karimzaki/Security-Architecture) | Framework model, decisions and field lessons |

Karim Zaki, Microsoft security architect. These are my own views. Corrections are welcome: open an issue.
