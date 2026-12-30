# Cross-tenant access that behaves

> How to connect two Microsoft 365 organizations, and which feature does what.

## In plain words

Two companies in the same group each have their own Microsoft 365. They want to chat, share files and find each other in search. Microsoft offers four different features for this, and the names are easy to confuse. This guide shows which feature solves which need, and five problems I met when connecting two organizations.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| Conditional Access | Rules in Entra ID that decide who can sign in, from where and with what proof |
| MFA | Multifactor authentication: a second proof besides the password |

</details>

## The problem

Two organizations under one group want to work as one. Teams chat works after a day, but people search does not, and some external users never meet the guest policies.

## Choose the right mechanism

| Need | Mechanism |
|---|---|
| Chat and call a known address | Teams external access |
| Join a team or a site | B2B collaboration |
| Shared channels without switching tenant | B2B direct connect |
| Automatic accounts and people search | Cross-tenant synchronization |

## Field lessons

1. **Consent is needed on both sides.** Turn on *automatically redeem invitations* in the source tenant's outbound settings **and** the target tenant's inbound settings. One side alone leaves provisioning in quarantine.
2. **Check the user type.** Synchronized users can be created as *Member*. Policies scoped only to guests will miss them.
3. **Member plus Invitation is a warning.** I treat that combination as a sign of broken provisioning and rebuild the link.
4. **Trust claims on purpose.** Accept MFA and device claims from the partner only after comparing baselines.
5. **After a tenant move, keep the old address identity.** Stamp the previous `LegacyExchangeDN` as an X500 address on the new mailbox, or Outlook autocomplete fails.

## Validation

| Test | Expected |
|---|---|
| Search a partner user in Teams | Found by name |
| Partner user opens an app | Your Conditional Access policy appears in the sign-in log |
| Remove the user in the source tenant | The target account is disabled or removed by the next cycle |

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:04 and SE:05 |
| Cloud Adoption Framework | Govern and Secure |
| Zero Trust | Verify explicitly; least privilege |
| Microsoft cloud security benchmark | Identity Management (IM) |
| ISO/IEC 27001:2022 Annex A | A.5.15, A.5.19 |

## References

- [Cross-tenant synchronization](https://learn.microsoft.com/entra/identity/multi-tenant-organizations/cross-tenant-synchronization-overview)
- [Cross-tenant access settings](https://learn.microsoft.com/entra/external-id/cross-tenant-access-overview)

[Repository home](../README.md)
