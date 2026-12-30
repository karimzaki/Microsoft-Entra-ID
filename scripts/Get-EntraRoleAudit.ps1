<#
.SYNOPSIS
  Exports active and eligible Entra role assignments with risk flags. Read-only.
.EXAMPLE
  ./Get-EntraRoleAudit.ps1 -OutputPath ./role-audit.csv
.NOTES
  Role: Global Reader or Security Reader. Module: Microsoft.Graph. Eligible assignments need Entra ID P2.
  The CSV holds personal data. Keep it out of source control.
#>
[CmdletBinding()]
param([string]$OutputPath = './role-audit.csv')
$ErrorActionPreference = 'Stop'

Connect-MgGraph -Scopes 'RoleManagement.Read.Directory', 'Directory.Read.All' -NoWelcome
# Role ID to role name.
$roles = @{}
Get-MgRoleManagementDirectoryRoleDefinition -All | ForEach-Object { $roles[$_.Id] = $_ }

# Active roles, plus the roles that people can activate in PIM.
$assignments = @(
    Get-MgRoleManagementDirectoryRoleAssignment -All |
        Select-Object PrincipalId, RoleDefinitionId, DirectoryScopeId, @{ n = 'State'; e = { 'Active' } }
    try {
        Get-MgRoleManagementDirectoryRoleEligibilitySchedule -All |
            Select-Object PrincipalId, RoleDefinitionId, DirectoryScopeId, @{ n = 'State'; e = { 'Eligible' } }
    } catch { Write-Warning "Eligible assignments not read: $($_.Exception.Message)" }
)

# One person can hold many roles. Remember each account to avoid asking Graph again.
$cache = @{}
$result = foreach ($a in $assignments) {
    if (-not $cache.ContainsKey($a.PrincipalId)) {
        $object = Get-MgDirectoryObject -DirectoryObjectId $a.PrincipalId
        $type = $object.AdditionalProperties['@odata.type'] -replace '#microsoft.graph.', ''
        $user = if ($type -eq 'user') {
            Get-MgUser -UserId $a.PrincipalId -Property DisplayName, UserPrincipalName, OnPremisesSyncEnabled, AccountEnabled
        }
        $cache[$a.PrincipalId] = [pscustomobject]@{
            Type    = $type
            Name    = if ($user) { $user.UserPrincipalName } else { $object.AdditionalProperties['displayName'] }
            Synced  = [bool]$user.OnPremisesSyncEnabled
            Enabled = if ($user) { $user.AccountEnabled } else { $null }
        }
    }
    $p = $cache[$a.PrincipalId]
    $role = $roles[$a.RoleDefinitionId].DisplayName
    # Things to discuss with the owner. A flag is a question, and some have a good answer.
    $flags = @(
        if ($p.Synced) { 'SyncedAccount' }
        if ($a.State -eq 'Active' -and $role -eq 'Global Administrator') { 'StandingGlobalAdmin' }
        if ($p.Type -eq 'servicePrincipal') { 'WorkloadIdentity' }
        if ($p.Enabled -eq $false) { 'DisabledAccount' }
    )
    [pscustomobject]@{ Principal = $p.Name; Type = $p.Type; Role = $role; State = $a.State; Scope = $a.DirectoryScopeId; Flags = $flags -join ';' }
}
$result | Sort-Object Role, Principal | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding utf8
$result | Group-Object Role, State | Sort-Object Count -Descending | Select-Object Count, Name | Format-Table -AutoSize
Write-Host "Saved $(@($result).Count) assignments to $OutputPath"
