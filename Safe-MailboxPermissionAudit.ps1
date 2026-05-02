<#
.SYNOPSIS
Audits FullAccess and SendAs permissions for a mailbox or group.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$Identity
)

Write-Host "Mailbox permissions for $Identity" -ForegroundColor Cyan
Get-MailboxPermission -Identity $Identity -ErrorAction SilentlyContinue |
    Where-Object {$_.IsInherited -eq $false -and $_.User -notlike "NT AUTHORITY\SELF"} |
    Select-Object Identity,User,AccessRights,Deny,IsInherited |
    Format-Table -Auto

Write-Host "`nRecipient permissions / SendAs for $Identity" -ForegroundColor Cyan
Get-RecipientPermission -Identity $Identity -ErrorAction SilentlyContinue |
    Where-Object {$_.Trustee -notlike "NT AUTHORITY\SELF"} |
    Select-Object Identity,Trustee,AccessRights,IsInherited |
    Format-Table -Auto
