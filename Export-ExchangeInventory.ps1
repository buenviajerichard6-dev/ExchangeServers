<#
.SYNOPSIS
Exports Exchange organization inventory to CSV files.
#>
[CmdletBinding()]
param(
    [string]$OutputPath = ".\reports"
)

New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null
$stamp = Get-Date -Format "yyyyMMdd-HHmmss"

Get-ExchangeServer | Export-Csv "$OutputPath\$stamp-exchange-servers.csv" -NoTypeInformation
Get-MailboxDatabase -Status | Export-Csv "$OutputPath\$stamp-mailbox-databases.csv" -NoTypeInformation
Get-Mailbox -ResultSize Unlimited | Select-Object DisplayName,Alias,PrimarySmtpAddress,Database,RecipientTypeDetails |
    Export-Csv "$OutputPath\$stamp-mailboxes.csv" -NoTypeInformation
Get-DistributionGroup -ResultSize Unlimited | Select-Object DisplayName,PrimarySmtpAddress,ManagedBy,RequireSenderAuthenticationEnabled |
    Export-Csv "$OutputPath\$stamp-distribution-groups.csv" -NoTypeInformation
Get-SendConnector | Export-Csv "$OutputPath\$stamp-send-connectors.csv" -NoTypeInformation
Get-ReceiveConnector | Export-Csv "$OutputPath\$stamp-receive-connectors.csv" -NoTypeInformation
Get-TransportRule | Export-Csv "$OutputPath\$stamp-transport-rules.csv" -NoTypeInformation
Get-ExchangeCertificate | Select-Object Thumbprint,Subject,Services,NotAfter |
    Export-Csv "$OutputPath\$stamp-certificates.csv" -NoTypeInformation

Write-Host "Inventory exported to $OutputPath" -ForegroundColor Green
