# 04 - Databases, DAG, and High Availability

## Mailbox databases

```powershell
Get-MailboxDatabase -Status | Format-Table Name,Server,Mounted,DatabaseSize,AvailableNewMailboxSpace -Auto
New-MailboxDatabase -Name DB02 -Server EXCH01 -EdbFilePath E:\DB02\DB02.edb -LogFolderPath F:\DB02
Mount-Database DB02
Dismount-Database DB02 -Confirm:$false
Set-MailboxDatabase DB02 -IssueWarningQuota 8GB -ProhibitSendQuota 9GB -ProhibitSendReceiveQuota 10GB
Remove-MailboxDatabase DB02 -Confirm:$false
```

## Database maintenance

```powershell
Get-MailboxDatabaseCopyStatus * | Format-Table Name,Status,CopyQueueLength,ReplayQueueLength,ContentIndexState -Auto
Update-MailboxDatabaseCopy DB01\EXCH02
Suspend-MailboxDatabaseCopy DB01\EXCH02 -ActivationOnly
Resume-MailboxDatabaseCopy DB01\EXCH02
```

## DAG

```powershell
Get-DatabaseAvailabilityGroup
New-DatabaseAvailabilityGroup -Name DAG01 -WitnessServer FS01 -WitnessDirectory C:\DAGWitness
Add-DatabaseAvailabilityGroupServer -Identity DAG01 -MailboxServer EXCH01
Remove-DatabaseAvailabilityGroupServer -Identity DAG01 -MailboxServer EXCH01 -Confirm:$false

Add-MailboxDatabaseCopy -Identity DB01 -MailboxServer EXCH02 -ActivationPreference 2
Remove-MailboxDatabaseCopy -Identity DB01\EXCH02 -Confirm:$false
Move-ActiveMailboxDatabase DB01 -ActivateOnServer EXCH02 -MountDialOverride BestAvailability
```

## DAG health

```powershell
Test-ReplicationHealth EXCH01
Get-MailboxDatabaseCopyStatus * | Sort-Object Status
Get-ClusterGroup
Get-ClusterNode
```

## Maintenance mode outline

```powershell
Set-ServerComponentState EXCH01 -Component HubTransport -State Draining -Requester Maintenance
Redirect-Message -Server EXCH01 -Target EXCH02.contoso.com
Suspend-ClusterNode EXCH01
Set-MailboxServer EXCH01 -DatabaseCopyActivationDisabledAndMoveNow $true
Set-MailboxServer EXCH01 -DatabaseCopyAutoActivationPolicy Blocked
Set-ServerComponentState EXCH01 -Component ServerWideOffline -State Inactive -Requester Maintenance

# Return from maintenance
Set-ServerComponentState EXCH01 -Component ServerWideOffline -State Active -Requester Maintenance
Resume-ClusterNode EXCH01
Set-MailboxServer EXCH01 -DatabaseCopyActivationDisabledAndMoveNow $false
Set-MailboxServer EXCH01 -DatabaseCopyAutoActivationPolicy Unrestricted
Set-ServerComponentState EXCH01 -Component HubTransport -State Active -Requester Maintenance
```
