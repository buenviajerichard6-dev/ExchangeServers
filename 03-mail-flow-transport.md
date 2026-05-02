# 03 - Mail Flow and Transport

## Connectors

```powershell
Get-SendConnector | Format-Table Name,AddressSpaces,SmartHosts,Enabled -Auto
New-SendConnector -Name "Internet Send" -AddressSpaces * -DNSRoutingEnabled $true -SourceTransportServers EXCH01
Set-SendConnector "Internet Send" -MaxMessageSize 50MB
Remove-SendConnector "Internet Send" -Confirm:$false

Get-ReceiveConnector -Server EXCH01
New-ReceiveConnector -Name "App Relay" -Server EXCH01 -Usage Custom -Bindings 0.0.0.0:25 -RemoteIPRanges 10.10.10.50
Set-ReceiveConnector "EXCH01\App Relay" -PermissionGroups AnonymousUsers
Get-ReceiveConnector "EXCH01\App Relay" | Add-ADPermission -User "NT AUTHORITY\Anonymous Logon" -ExtendedRights "Ms-Exch-SMTP-Accept-Any-Recipient"
```

## Transport configuration

```powershell
Get-TransportConfig | Format-List MaxSendSize,MaxReceiveSize,ExternalPostmasterAddress
Set-TransportConfig -MaxSendSize 50MB -MaxReceiveSize 50MB
Get-TransportService EXCH01 | Format-List *MessageTracking*,*ProtocolLog*
Set-TransportService EXCH01 -MessageTrackingLogEnabled $true -MessageTrackingLogMaxAge 30.00:00:00
```

## Transport rules

```powershell
Get-TransportRule
New-TransportRule -Name "Block External Auto Forward" -SentToScope NotInOrganization -MessageTypeMatches AutoForward -RejectMessageReasonText "External auto-forwarding is not allowed."
Set-TransportRule "Block External Auto Forward" -Mode Enforce
Disable-TransportRule "Block External Auto Forward"
Enable-TransportRule "Block External Auto Forward"
Remove-TransportRule "Block External Auto Forward" -Confirm:$false
```

## Accepted domains and email address policies

```powershell
Get-AcceptedDomain
New-AcceptedDomain -Name contoso.com -DomainName contoso.com -DomainType Authoritative
Set-AcceptedDomain contoso.com -DomainType InternalRelay

Get-EmailAddressPolicy
Update-EmailAddressPolicy "Default Policy"
New-EmailAddressPolicy -Name "Contoso Policy" -IncludedRecipients MailboxUsers -EnabledEmailAddressTemplates "SMTP:@contoso.com"
```

## Queues

```powershell
Get-Queue
Get-Message -Queue EXCH01\Submission
Retry-Queue EXCH01\Submission -Resubmit $true
Suspend-Queue EXCH01\Submission
Resume-Queue EXCH01\Submission
Remove-Message -Identity EXCH01\123\456 -WithNDR $false -Confirm:$false
```

## Message tracking

```powershell
Get-MessageTrackingLog -Server EXCH01 -Start (Get-Date).AddHours(-4) -End (Get-Date) -Sender user@contoso.com
Get-MessageTrackingLog -Server EXCH01 -Recipients recipient@contoso.com -EventId RECEIVE -Start "2026-05-01 00:00" -End "2026-05-02 23:59"
Get-TransportService | ForEach-Object {
  Get-MessageTrackingLog -Server $_.Name -MessageId "<message-id@domain>" -Start (Get-Date).AddDays(-2)
}
```
