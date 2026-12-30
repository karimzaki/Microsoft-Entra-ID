# Conditional Access baseline

> Ten sign-in rules that work as one design, with a safe way to turn them on.

## In plain words

Conditional Access is the set of rules that decides who can sign in, from which device, and with what proof. Many companies add rules one by one for years, until nobody can explain the whole picture. This guide gives you ten small rules that work together. Each rule is a file you can import. All of them start in report-only mode, which means they record what *would* happen and block nobody.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| Conditional Access | Rules in Entra ID that decide who can sign in, from where and with what proof |
| MFA | Multifactor authentication: a second proof besides the password |
| Report-only | The rule records what it would do, but does not block |

</details>

## The problem

Many tenants have plenty of policies and no design. Names do not explain intent, exclusions grow, and nobody can say which sign-ins no policy covers. I start from ten small policies with one job each.

## Policy set

| Policy | Name | Why it exists |
|---|---|---|
| [CA001](policies/CA001-AllUsers-RequireMFA.json) | AllUsers-RequireMFA | Baseline for every user and resource |
| [CA002](policies/CA002-AllUsers-BlockLegacyAuth.json) | AllUsers-BlockLegacyAuth | Legacy clients cannot complete MFA |
| [CA003](policies/CA003-AllUsers-BlockDeviceCodeFlow.json) | AllUsers-BlockDeviceCodeFlow | Removes a common phishing path |
| [CA004](policies/CA004-Admins-PhishingResistantMFA.json) | Admins-PhishingResistantMFA | Strongest method for the highest impact |
| [CA005](policies/CA005-NonAdmins-BlockAdminPortals.json) | NonAdmins-BlockAdminPortals | Standard users rarely need admin portals or Azure management |
| [CA006](policies/CA006-AllUsers-SignInRisk-RequireMFA.json) | AllUsers-SignInRisk-RequireMFA | Challenges medium and high risk sign-ins |
| [CA007](policies/CA007-AllUsers-UserRisk-Remediate.json) | AllUsers-UserRisk-Remediate | Forces remediation of high risk users |
| [CA008](policies/CA008-AllUsers-BlockUnapprovedCountries.json) | AllUsers-BlockUnapprovedCountries | Reduces noise; not a security boundary |
| [CA009](policies/CA009-Windows-RequireManagedDevice.json) | Windows-RequireManagedDevice | Desktop apps only on managed devices |
| [CA010](policies/CA010-Windows-BYOD-RequireAppProtection.json) | Windows-BYOD-RequireAppProtection | Browser access from personal devices in a protected Edge profile |

All ten are exported as **report-only**. Risk policies need Entra ID P2.

## Design decisions

| Decision | Reason |
|---|---|
| One purpose per policy | A failure points to one control. Never combine user risk and sign-in risk. |
| Emergency access group excluded from every policy | Recovery must not depend on the control that failed |
| Risk signals for anonymous networks, not IP lists | Exit addresses change daily; the risk engine tracks them |
| Country block is a noise filter | An attacker can rent an address in an approved country |
| Compliant network evaluated later | Stronger than country, but needs Global Secure Access and its own license check |

## Rollout gates

| Gate | Evidence to pass |
|---|---|
| 0. Prepare | Two emergency accounts tested, users registered for MFA, password writeback on for hybrid users |
| 1. Report-only | Seven days or more, including a month-end if finance systems are in scope |
| 2. Impact review | [report-only-impact](../identity-protection/hunting/report-only-impact.kql) reviewed; each failure has an owner |
| 3. Pilot | IT and one business team enforced; service desk briefed |
| 4. Enforce | Enable one policy at a time: CA002, CA003, CA001, CA004, then the rest |
| 5. Operate | Review exclusions monthly and [coverage gaps](../identity-protection/hunting/signins-without-policy.kql) weekly |

**Way back:** set the single policy to report-only. Do not add a broad exclusion to fix one user.

## Before importing

- Replace every placeholder. The [import script](../scripts/New-ConditionalAccessBaseline.ps1) stops if one remains.
- CA003 excludes Device Registration Service, as Microsoft advises for tenants that use device code flow for registration.
- CA005 blocks Azure management for standard users. Add engineers who use Azure before enforcing.
- CA010 accepts app protection **or** a compliant device. With app protection alone, managed devices in scope are blocked. In practice it allows Microsoft Edge only on personal devices. Pair it with the [Windows app protection design](https://github.com/karimzaki/Microsoft-Intune).

Read the [traps](traps.md) next.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:05 and SE:10; Operational Excellence through staged rollout; Reliability through emergency access |
| Cloud Adoption Framework | Secure, Govern and Manage |
| Zero Trust | Verify explicitly; least privilege; assume breach |
| Microsoft cloud security benchmark | Identity Management (IM), Privileged Access (PA) |
| ISO/IEC 27001:2022 Annex A | A.5.15, A.8.2, A.8.5 |

## References

- [Plan a Conditional Access deployment](https://learn.microsoft.com/entra/identity/conditional-access/plan-conditional-access)
- [Block authentication flows](https://learn.microsoft.com/entra/identity/conditional-access/policy-block-authentication-flows)
- [Risk policies](https://learn.microsoft.com/entra/id-protection/howto-identity-protection-configure-risk-policies)
- [Emergency access accounts](https://learn.microsoft.com/entra/identity/role-based-access-control/security-emergency-access)

[Repository home](../README.md)
