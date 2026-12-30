# Conditional Access traps

> The most dangerous policy is the one that is turned on and matches nothing.

| Trap | What you see | What is happening | Fix |
|---|---|---|---|
| Policy never matches | No *matched policies* in the sign-in record | A condition is empty or contradicts another | Test with What If, then confirm in the sign-in log |
| "Not applied" read as a gap | Failed spray attempts show no policy | Conditional Access runs after the first factor; the password had already failed | Judge coverage on successful sign-ins |
| Broad device filter | Managed devices are challenged, or personal ones pass | AND and OR precedence is not what was intended | Use the shortest rule that works, such as `device.deviceOwnership -eq "Company"` |
| Synchronized partners skip guest policies | External users are not challenged | Cross-tenant sync can create them as *Member*, not *Guest* | Scope by external user type or a dynamic group, not only by guests |
| Location block looks complete | A few foreign sign-ins still succeed | Some Windows sign-in and registration traffic had no policy applied | Query successes where no policy applied |
| VPN users raise risk | Normal users show foreign sign-ins | A home router, not the laptop, sends traffic abroad | Compare the same user on mobile data and home network |
| Exclusion becomes permanent | The travel group only grows | No expiry or owner | Use access packages or access reviews with an end date |
| Enforced policy blocks a hidden service account | A scheduled job fails at night | A user account runs automation | Move it to a managed identity or a workload identity |

## A quick test for any policy

1. Which sign-in should this stop? Name it.
2. Show that sign-in failing in report-only.
3. Show a normal sign-in that is not affected.
4. Show who can bypass it, and why.

If one of the four is missing, the policy is not ready.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:05 and SE:11; Operational Excellence |
| Cloud Adoption Framework | Secure and Manage |
| Zero Trust | Verify explicitly |
| Microsoft cloud security benchmark | Identity Management (IM) |

## References

- [Troubleshoot with What If](https://learn.microsoft.com/entra/identity/conditional-access/what-if-tool)
- [Network assignment](https://learn.microsoft.com/entra/identity/conditional-access/concept-assignment-network)

[Repository home](../README.md)
