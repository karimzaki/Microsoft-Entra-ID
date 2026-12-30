# Identity Protection and password defense

> How account lockout, banned passwords and risk rules work together against password attacks.

## In plain words

In a password spray, an attacker tries one common password against many users. Microsoft Entra ID has three defenses: it locks accounts, it rejects weak passwords, and it reacts to risky sign-ins. Companies often set each one alone, so they work against each other. This guide explains how each defense works and gives settings that fit together.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| MFA | Multifactor authentication: a second proof besides the password |

</details>

## The problem

Password spray works because people choose patterns and because defenders tune each control alone. Three controls need to be designed together: lockout, banned passwords and risk policy.

## 1. Lockout: the cloud must trip first

| Setting | Rule | Example |
|---|---|---|
| Threshold | Entra lower than Active Directory; AD at least two or three times higher | Entra 10, AD 20 or more |
| Duration | Entra longer than Active Directory | Entra 120 seconds, AD 1 minute |

Entra uses seconds and Active Directory uses minutes. If Active Directory trips first, an outsider can lock out your staff from the internet when pass-through authentication is used.

## 2. Banned passwords: do the math

Entra normalizes the password, then scores it. Each banned term is one point, each remaining character is one point, and five points are needed.

| Password after normalization | Score | Result |
|---|---|---|
| contoso + blank + 1 + 2 | 4 | Rejected |
| contoso + blank + f + 9 + ! | 5 | Accepted |

A company name plus a year can still pass, because each digit scores a point. My conclusions:

- Add company, product, city and project names to the custom list, but do not expect the list to stop increments.
- Extend it to Active Directory with the Password Protection agent. Start in audit mode, then enforce.
- Stop forced periodic expiry. It teaches users to increment. Change on evidence of compromise instead.
- Move people to passkeys or Windows Hello for Business. That removes the problem.

## 3. Risk policies

| Policy | Level | Control |
|---|---|---|
| Sign-in risk | Medium and high | MFA, sign-in frequency every time |
| User risk | High | Require risk remediation |

*Require risk remediation* is Microsoft's current recommendation. It handles password and passwordless users. Hybrid users need password writeback, and everyone must register MFA first.

**Read detections carefully.** A password spray detection is raised only after a password matched. No detection does not mean no spray. A dismissed risk is a decision, not evidence.

## 4. Connect the signals

Impossible travel in Defender for Cloud Apps can use the governance action **Confirm user compromised**. That raises user risk, and CA007 then acts. One policy handles both products, so no extra rule is needed.

Investigation steps are in [isoc](https://github.com/karimzaki/isoc). Readiness checks are in [hunting](hunting/README.md).

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:05 and SE:10 |
| Cloud Adoption Framework | Secure and Manage |
| Zero Trust | Verify explicitly; assume breach |
| Microsoft cloud security benchmark | Identity Management (IM), Logging and Threat Detection (LT) |
| ISO/IEC 27001:2022 Annex A | A.5.17, A.8.5 |

## References

- [Smart Lockout](https://learn.microsoft.com/entra/identity/authentication/howto-password-smart-lockout)
- [Password Protection scoring](https://learn.microsoft.com/entra/identity/authentication/concept-password-ban-bad)
- [Configure risk policies](https://learn.microsoft.com/entra/id-protection/howto-identity-protection-configure-risk-policies)
- [Investigate risk](https://learn.microsoft.com/entra/id-protection/howto-identity-protection-investigate-risk)

[Repository home](../README.md)
