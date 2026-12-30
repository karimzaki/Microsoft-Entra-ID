#Requires -Version 7.0
<#
.SYNOPSIS
  Imports the report-only Conditional Access baseline.
.DESCRIPTION
  Reads JSON policies, stops if a placeholder remains, forces report-only state and skips names that already exist.
  Without -Apply the script only shows the plan.
.EXAMPLE
  ./New-ConditionalAccessBaseline.ps1 -Path ../conditional-access/policies
.EXAMPLE
  ./New-ConditionalAccessBaseline.ps1 -Path ../conditional-access/policies -Apply
.NOTES
  Role: Conditional Access Administrator. Modules: Microsoft.Graph.Authentication, Microsoft.Graph.Identity.SignIns.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)][string]$Path,
    [switch]$Apply
)
$ErrorActionPreference = 'Stop'

$files = Get-ChildItem -Path $Path -Filter '*.json' | Sort-Object Name
if (-not $files) { throw "No JSON policies found in $Path" }

$plan = foreach ($file in $files) {
    $raw = Get-Content -Path $file.FullName -Raw
    # Find placeholders that nobody replaced yet.
    $missing = [regex]::Matches($raw, '<[A-Z0-9_]+>').Value | Sort-Object -Unique
    $body = $raw | ConvertFrom-Json -AsHashtable
    # Whatever the file says, new policies always start in report-only mode.
    $body.state = 'enabledForReportingButNotEnforced'
    [pscustomobject]@{ Name = $body.displayName; Placeholders = $missing -join ', '; Body = $body }
}
$plan | Format-Table Name, Placeholders -AutoSize

if (-not $Apply) { Write-Host 'Plan only. Use -Apply to create the policies in report-only mode.'; return }
if ($plan.Placeholders -ne '') { throw 'Replace every placeholder before using -Apply.' }

Connect-MgGraph -Scopes 'Policy.Read.All', 'Policy.ReadWrite.ConditionalAccess', 'Application.Read.All' -NoWelcome
# Never overwrite a policy with the same name.
$existing = (Get-MgIdentityConditionalAccessPolicy -All).DisplayName
foreach ($item in $plan) {
    if ($item.Name -in $existing) { Write-Warning "Skipped, already exists: $($item.Name)"; continue }
    if ($PSCmdlet.ShouldProcess($item.Name, 'Create report-only policy')) {
        $null = New-MgIdentityConditionalAccessPolicy -BodyParameter $item.Body
        Write-Host "Created: $($item.Name)"
    }
}
