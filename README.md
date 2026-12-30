# Microsoft Entra ID

Private Microsoft security engineering knowledge repository for reusable, sanitized resources.

## Repository structure

| Directory | Purpose |
|---|---|
| [conditional-access/](conditional-access/) | Sanitized Conditional Access policy designs and exports |
| [identity-protection/](identity-protection/) | Identity risk and authentication security guidance |
| [scripts/](scripts/) | Graph PowerShell lifecycle and assessment scripts |
| [hybrid-identity/](hybrid-identity/) | Hybrid identity and authentication documentation |

## Contribution and security standards

- Never commit credentials, secrets, personal data, customer names or live tenant identifiers.
- Use sanitized samples and document prerequisites, permissions, supported versions and expected results.
- Test changes in a non-production environment; document validation, exceptions and rollback where applicable.
- Review changes and verify product guidance against [Microsoft Learn](https://learn.microsoft.com/entra/).
- Treat examples as draft until tested and approved for deployment.
