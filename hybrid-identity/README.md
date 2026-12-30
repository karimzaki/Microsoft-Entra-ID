# The password reset that did not reach the cloud

> An administrator changed a password in the office. Microsoft 365 still accepted the old one. This page explains why, and how to avoid it.

## In plain words

Many companies have two user directories. **Active Directory** runs on servers in the office. **Entra ID** runs in the cloud and controls Microsoft 365. A program called Entra Connect copies users and passwords from the first to the second.

People expect that a password changed in one place is changed in both. There is one common case where this does not happen, and it is the case administrators use most during an emergency.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| MFA | Multifactor authentication: a second proof besides the password |
| Smart Lockout | Entra ID stops sign-ins for a short time after many wrong passwords |

</details>

<img src="../visuals/01-password-reset.png" alt="How a password reset did not reach the cloud" width="560">

## The story

| Step | What happened |
|---|---|
| 1 | An attacker was trying passwords against one user account from the internet. |
| 2 | An administrator reset the password in Active Directory. |
| 3 | The administrator selected **User must change password at next logon**. This is a common habit. |
| 4 | Hours later, the cloud sign-in log showed that the attacker had used the **correct** password. |
| 5 | The sign-in did not succeed, because Smart Lockout had already locked the account for that attacker. |

Nobody entered the account. But everyone believed that the old password was dead, and it was not.

## Why it happened

When you select *User must change password at next logon*, Active Directory treats the new password as **temporary**. By default, Entra Connect does **not** copy a temporary password to the cloud for an existing user. The cloud keeps the password it already had.

So there were two passwords for one person:

| Place | Password after the reset |
|---|---|
| Active Directory (office) | New temporary password |
| Entra ID (Microsoft 365) | **Old password, still accepted** |

**A note about the documentation.** Microsoft's table says that in this situation the user cannot sign in to Entra ID until the password is changed on-premises. In this case the log showed something different: the old password was still accepted, and the cloud password date had not changed. That is why I always check the date and never assume.

## The correct way to reset during an incident

1. Disable the account in Active Directory and run a synchronization.
2. Revoke the user's sessions in Entra ID, so existing sign-ins end.
3. Reset the password again with **User must change password at next logon** cleared.
4. Wait a few minutes. Password synchronization runs about every two minutes.
5. **Check the password date in Entra ID.** It must be newer than the reset. The script [Test-HybridPasswordSync.ps1](../scripts/Test-HybridPasswordSync.ps1) does this check.
6. Confirm the user's MFA methods.
7. Enable the account and give the password to the user in person.

## Can I still use temporary passwords?

Yes. Turn on the Entra Connect setting `UserForcePasswordChangeOnLogonEnabled`. Microsoft says to use it only when self-service password reset and password writeback are both enabled. Test it with one user first.

## Other changes that do not reach the cloud

| Change in Active Directory | What the cloud does |
|---|---|
| New permanent password | Receives it, usually within a few minutes |
| Temporary password | Does not receive it, unless the setting above is on |
| Account **disabled** | Receives it at the next directory synchronization |
| Account **expired** (end date reached) | Does **not** receive it. The user can still sign in to Microsoft 365. |
| Password expired | The cloud password still works by default |

The *expired account* row is important for contractors. If you use end dates, run a daily job that disables expired accounts.

## Two more lessons from this case

- **Convert all times to UTC first.** One export mixed local time and UTC. The first timeline showed the events in the wrong order.
- **Protect the Entra Connect server like a domain controller.** It can read password data and change accounts.

The full investigation steps are in [isoc](https://github.com/karimzaki/isoc).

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
