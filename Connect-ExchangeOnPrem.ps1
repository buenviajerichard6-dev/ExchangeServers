<#
.SYNOPSIS
Creates a remote Exchange Management Shell session to an on-prem Exchange server.

.EXAMPLE
.\Connect-ExchangeOnPrem.ps1 -ExchangeServer EXCH01.contoso.com
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$ExchangeServer,

    [System.Management.Automation.PSCredential]$Credential = (Get-Credential)
)

$uri = "http://$ExchangeServer/PowerShell/"
Write-Host "Connecting to $uri ..." -ForegroundColor Cyan

$session = New-PSSession -ConfigurationName Microsoft.Exchange `
    -ConnectionUri $uri `
    -Authentication Kerberos `
    -Credential $Credential

Import-PSSession $session -DisableNameChecking -AllowClobber
Write-Host "Connected. Use Remove-PSSession `$session when finished." -ForegroundColor Green
