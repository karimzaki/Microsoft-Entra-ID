# Scripts

> Three scripts, and what each one is allowed to change.

## In plain words

Three PowerShell scripts support the guides in this repository. Two only read information. One can create sign-in rules, but only if you add `-Apply`, and only in report-only mode.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| Report-only | The rule records what it would do, but does not block |

</details>

| Script | Changes anything? | Purpose |
|---|---|---|
| [New-ConditionalAccessBaseline.ps1](New-ConditionalAccessBaseline.ps1) | Only with `-Apply`, and only in report-only | Imports the policy baseline |
| [Get-EntraRoleAudit.ps1](Get-EntraRoleAudit.ps1) | No | Exports role assignments with risk flags |
| [Test-HybridPasswordSync.ps1](Test-HybridPasswordSync.ps1) | No | Proves a reset reached the cloud |

Scripting standards are in [Security-Automation](https://github.com/karimzaki/Security-Automation). Keep exported CSV files out of source control.

[Repository home](../README.md)
