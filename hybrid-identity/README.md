# Hybrid identity: what does not synchronize

> Two directories, one user, and a short list of things they never tell each other.

## The case behind this guide

An account was under password spray, so an administrator reset it in Active Directory with **User must change password at next logon** selected. Hours later the cloud accepted the *old* password. Smart Lockout stopped the sign-in, so no access was gained. The reset had looked complete to everyone involved.

## Why it happened

| Change in Active Directory | Default effect in Entra ID with password hash sync |
|---|---|
| New permanent password | Synchronizes, usually within a couple of minutes |
| Temporary password (*must change at next logon*) | **Not synchronized** for existing users unless `UserForcePasswordChangeOnLogonEnabled` is on |
| Account disabled | Synchronizes with the directory sync cycle |
| Account *expired* | **Not synchronized**; the cloud account stays active |
| Password expired | Not enforced in the cloud by default |

Microsoft documents that the temporary password is not synchronized. Its table says the user then cannot sign in to Entra ID until the password is changed on-premises. In this case the sign-in log showed the previous password still being accepted, and the cloud password date had not moved. So I verify instead of assuming. A brand-new synchronized user behaves differently: the cloud account always starts with a forced change.

## Design choices

| Option | Use when | Watch for |
|---|---|---|
| Clear the change-at-next-logon box for incident resets | Always, for compromised accounts | Hand over the password in person |
| Turn on `UserForcePasswordChangeOnLogonEnabled` | Self-service reset and password writeback are both enabled | Test with a pilot user |
| Scheduled job that disables expired accounts | Contractors use expiry dates | The job itself needs monitoring |

## Prove the reset

Run [Test-HybridPasswordSync.ps1](../scripts/Test-HybridPasswordSync.ps1). It compares the two password dates and tells you whether the cloud has caught up. The full containment order is in [isoc](https://github.com/karimzaki/isoc).

## Two habits that save hours

- **Convert to UTC before building a timeline.** Portal exports can mix local time and UTC in one row.
- **Protect the sync server like a domain controller.** It can change credentials in both directions.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:05 and SE:12; Reliability |
| Cloud Adoption Framework | Secure and Manage |
| Zero Trust | Assume breach; verify explicitly |
| Microsoft cloud security benchmark | Identity Management (IM), Incident Response (IR) |
| ISO/IEC 27001:2022 Annex A | A.5.17, A.5.26 |

## References

- [Password hash synchronization](https://learn.microsoft.com/entra/identity/hybrid/connect/how-to-connect-password-hash-synchronization)
- [Troubleshoot password hash sync](https://learn.microsoft.com/entra/identity/hybrid/connect/tshoot-connect-password-hash-synchronization)
- [Revoke user access](https://learn.microsoft.com/entra/identity/users/users-revoke-access)

[Repository home](../README.md)
