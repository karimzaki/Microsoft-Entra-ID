<#
.SYNOPSIS
  Checks whether an on-premises password reset reached Entra ID. Read-only.
.DESCRIPTION
  Compares the Active Directory and Entra ID password dates in UTC and reports the temporary password case.
.EXAMPLE
  ./Test-HybridPasswordSync.ps1 -SamAccountName '<SAM_ACCOUNT_NAME>' -UserPrincipalName '<USER_UPN>'
.NOTES
  Modules: ActiveDirectory, Microsoft.Graph.Users. Graph scope: User.Read.All.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$SamAccountName,
    [Parameter(Mandatory)][string]$UserPrincipalName,
    [int]$ToleranceMinutes = 5
)
$ErrorActionPreference = 'Stop'

$ad = Get-ADUser -Identity $SamAccountName -Properties pwdLastSet, Enabled
Connect-MgGraph -Scopes 'User.Read.All' -NoWelcome
$cloud = Get-MgUser -UserId $UserPrincipalName -Property LastPasswordChangeDateTime, AccountEnabled

# pwdLastSet is 0 when "User must change password at next logon" is selected.
$temporary = $ad.pwdLastSet -eq 0
$adDate = if ($temporary) { $null } else { [datetime]::FromFileTimeUtc($ad.pwdLastSet) }
$cloudDate = if ($cloud.LastPasswordChangeDateTime) { $cloud.LastPasswordChangeDateTime.ToUniversalTime() } else { $null }

# Compare the two dates. A few minutes of difference is normal synchronization time.
$verdict = if ($temporary) {
    'NOT SYNCED: temporary password in AD. The previous cloud password may still work.'
} elseif ($null -eq $cloudDate) {
    'UNKNOWN: Entra ID returned no password date.'
} elseif ($cloudDate -ge $adDate.AddMinutes(-$ToleranceMinutes)) {
    'IN SYNC: the cloud password is as recent as the AD password.'
} else {
    'NOT SYNCED: the cloud password is older than the AD password.'
}
[pscustomobject]@{
    AdPasswordSetUtc    = $adDate
    CloudPasswordSetUtc = $cloudDate
    AdEnabled           = $ad.Enabled
    CloudEnabled        = $cloud.AccountEnabled
    Verdict             = $verdict
}
