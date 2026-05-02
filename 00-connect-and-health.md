# 00 - Connect, Server Inventory, and Health

## Exchange shell / connection

```powershell
# Confirm Exchange cmdlets are loaded
Get-Command Get-ExchangeServer

# View Exchange servers and versions
Get-ExchangeServer | Format-Table Name,AdminDisplayVersion,ServerRole,Site -Auto

# Remote PowerShell if tools are not installed locally
$UserCredential = Get-Credential
$Session = New-PSSession -ConfigurationName Microsoft.Exchange `
  -ConnectionUri http://EXCHANGE-SERVER.contoso.com/PowerShell/ `
  -Authentication Kerberos `
  -Credential $UserCredential
Import-PSSession $Session -DisableNameChecking
```

## Server health

```powershell
Get-ServerHealth EXCH01 | Where-Object {$_.AlertValue -ne "Healthy"}
Get-HealthReport EXCH01
Test-ServiceHealth EXCH01
Test-SystemHealth
Get-ExchangeDiagnosticInfo -Server EXCH01 -Process MSExchangeTransport
```

## Services

```powershell
Get-Service *Exchange* | Sort-Object Status,Name
Restart-Service MSExchangeTransport
Restart-Service MSExchangeFrontEndTransport
Restart-Service W3SVC
iisreset /noforce
```

## Version and updates

```powershell
Get-ExchangeServer | Select-Object Name,Edition,AdminDisplayVersion
Get-Command ExSetup | ForEach-Object {$_.FileVersionInfo}
```

## Active Directory scope

```powershell
Get-ADServerSettings
Set-ADServerSettings -ViewEntireForest $true
```
