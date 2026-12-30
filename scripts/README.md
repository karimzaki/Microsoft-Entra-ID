# Scripts

> Read first, plan second, change last.

| Script | Changes anything? | Purpose |
|---|---|---|
| [New-ConditionalAccessBaseline.ps1](New-ConditionalAccessBaseline.ps1) | Only with `-Apply`, and only in report-only | Imports the policy baseline |
| [Get-EntraRoleAudit.ps1](Get-EntraRoleAudit.ps1) | No | Exports role assignments with risk flags |
| [Test-HybridPasswordSync.ps1](Test-HybridPasswordSync.ps1) | No | Proves a reset reached the cloud |

Scripting standards are in [Security-Automation](https://github.com/karimzaki/Security-Automation). Keep exported CSV files out of source control.

[Repository home](../README.md)
