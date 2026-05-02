<#
.SYNOPSIS
Exports a basic daily health report for Exchange Server 2019 / SE.

.EXAMPLE
.\Daily-ExchangeHealthCheck.ps1 -OutputPath C:\Reports\Exchange
#>
[CmdletBinding()]
param(
    [string]$OutputPath = ".\reports"
)

New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
$stamp = Get-Date -Format "yyyyMMdd-HHmmss"

$servers = Get-ExchangeServer | Sort-Object Name

$servers | Select-Object Name,AdminDisplayVersion,ServerRole,Site |
    Export-Csv "$OutputPath\$stamp-servers.csv" -NoTypeInformation

foreach ($server in $servers) {
    Test-ServiceHealth $server.Name |
        Export-Csv "$OutputPath\$stamp-$($server.Name)-servicehealth.csv" -NoTypeInformation

    Get-ServerHealth $server.Name |
        Where-Object {$_.AlertValue -ne "Healthy"} |
        Export-Csv "$OutputPath\$stamp-$($server.Name)-unhealthy-monitors.csv" -NoTypeInformation
}

Get-MailboxDatabase -Status |
    Select-Object Name,Server,Mounted,DatabaseSize,AvailableNewMailboxSpace |
    Export-Csv "$OutputPath\$stamp-databases.csv" -NoTypeInformation

Get-MailboxDatabaseCopyStatus * |
    Select-Object Name,Status,CopyQueueLength,ReplayQueueLength,ContentIndexState |
    Export-Csv "$OutputPath\$stamp-db-copy-status.csv" -NoTypeInformation

Get-Queue |
    Select-Object Identity,DeliveryType,Status,MessageCount,NextHopDomain |
    Export-Csv "$OutputPath\$stamp-queues.csv" -NoTypeInformation

Write-Host "Health report exported to $OutputPath" -ForegroundColor Green
