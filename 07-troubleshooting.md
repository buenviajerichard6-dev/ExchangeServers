# 07 - Troubleshooting Cmdlets

## Mail flow troubleshooting

```powershell
Test-Mailflow EXCH01
Get-Queue
Get-Message -Queue EXCH01\Submission | Select-Object FromAddress,Recipients,Status,Subject
Get-MessageTrackingLog -Server EXCH01 -Sender user@contoso.com -Start (Get-Date).AddHours(-2)
```

## User cannot send as group/shared mailbox

```powershell
Get-RecipientPermission group@contoso.com | Where-Object {$_.Trustee -like "*username*"}
Get-ADPermission "group" | Where-Object {$_.ExtendedRights -like "*Send-As*" -and $_.User -like "*username*"}
Get-DistributionGroup group@contoso.com | Format-List AcceptMessagesOnlyFrom*,RejectMessagesFrom*,RequireSenderAuthenticationEnabled,GrantSendOnBehalfTo
Get-MessageTrackingLog -Sender user@contoso.com -Recipients group@contoso.com -Start (Get-Date).AddHours(-4)
```

## Mailbox access issues

```powershell
Test-MAPIConnectivity -Identity jsmith
Test-OutlookConnectivity
Test-WebServicesConnectivity -MailboxCredential (Get-Credential)
Get-CASMailbox jsmith | Format-List *Enabled*
Set-CASMailbox jsmith -MAPIEnabled $true -OWAEnabled $true -EwsEnabled $true -ActiveSyncEnabled $true
```

## Database and DAG issues

```powershell
Get-MailboxDatabaseCopyStatus * | Format-Table Name,Status,CopyQueueLength,ReplayQueueLength,ContentIndexState -Auto
Test-ReplicationHealth EXCH01
Move-ActiveMailboxDatabase DB01 -ActivateOnServer EXCH02 -MountDialOverride BestAvailability
```

## Transport rule hit validation

```powershell
Get-TransportRule "Rule Name" | Format-List
Get-MessageTrackingLog -Server EXCH01 -Start (Get-Date).AddHours(-6) -Sender user@contoso.com -Recipients recipient@contoso.com |
  Select-Object Timestamp,EventId,Source,Sender,Recipients,MessageSubject,RecipientStatus
```

## Common service resets

```powershell
Restart-Service MSExchangeTransport
Restart-Service MSExchangeFrontEndTransport
Restart-Service MSExchangeIS
iisreset /noforce
```
