<#
.SYNOPSIS
Searches message tracking logs across Exchange transport servers.

.EXAMPLE
.\Search-MessageTracking.ps1 -Sender user@contoso.com -Start (Get-Date).AddHours(-24) -End (Get-Date)
#>
[CmdletBinding()]
param(
    [string]$Sender,
    [string]$Recipient,
    [string]$MessageId,
    [datetime]$Start = (Get-Date).AddHours(-24),
    [datetime]$End = (Get-Date),
    [string]$OutputCsv
)

$servers = Get-TransportService | Select-Object -ExpandProperty Name
$results = foreach ($server in $servers) {
    $params = @{
        Server = $server
        Start  = $Start
        End    = $End
        ErrorAction = "SilentlyContinue"
    }
    if ($Sender) { $params.Sender = $Sender }
    if ($Recipient) { $params.Recipients = $Recipient }
    if ($MessageId) { $params.MessageId = $MessageId }

    Get-MessageTrackingLog @params
}

$selected = $results | Select-Object Timestamp,ServerHostname,EventId,Source,Sender,Recipients,MessageSubject,RecipientStatus,MessageId

if ($OutputCsv) {
    $selected | Export-Csv $OutputCsv -NoTypeInformation
    Write-Host "Exported to $OutputCsv" -ForegroundColor Green
} else {
    $selected | Format-Table -Auto
}
