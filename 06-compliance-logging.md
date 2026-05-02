# 06 - Compliance, Audit, and Logging

## Mailbox audit

```powershell
Get-Mailbox jsmith | Format-List AuditEnabled,AuditLogAgeLimit
Set-Mailbox jsmith -AuditEnabled $true
Search-MailboxAuditLog -Identity jsmith -ShowDetails -StartDate (Get-Date).AddDays(-7) -EndDate (Get-Date)
```

## Admin audit

```powershell
Get-AdminAuditLogConfig
Set-AdminAuditLogConfig -AdminAuditLogEnabled $true
Search-AdminAuditLog -Cmdlets Set-Mailbox,Add-MailboxPermission -StartDate (Get-Date).AddDays(-7) -EndDate (Get-Date)
```

## Journaling

```powershell
Get-JournalRule
New-JournalRule -Name "Journal Executives" -JournalEmailAddress journal@contoso.com -Recipient execs@contoso.com -Scope Global -Enabled $true
Disable-JournalRule "Journal Executives"
Remove-JournalRule "Journal Executives" -Confirm:$false
```

## Retention

```powershell
Get-RetentionPolicy
Get-RetentionPolicyTag
New-RetentionPolicyTag "Delete 7 Years" -Type All -RetentionEnabled $true -AgeLimitForRetention 2555 -RetentionAction PermanentlyDelete
New-RetentionPolicy "Default Retention" -RetentionPolicyTagLinks "Delete 7 Years"
Set-Mailbox jsmith -RetentionPolicy "Default Retention"
Start-ManagedFolderAssistant jsmith
```

## Mailbox search / discovery

```powershell
Get-MailboxSearch
New-MailboxSearch -Name "Legal Search 001" -SourceMailboxes jsmith -SearchQuery 'subject:"invoice"' -TargetMailbox discovery@contoso.com -TargetFolder "Search001" -LogLevel Full
Start-MailboxSearch "Legal Search 001"
Get-MailboxSearch "Legal Search 001" | Format-List Status,PercentComplete,ResultSize
Remove-MailboxSearch "Legal Search 001" -Confirm:$false
```

## Logs and protocol logging

```powershell
Get-TransportService EXCH01 | Format-List MessageTrackingLogEnabled,MessageTrackingLogPath
Set-TransportService EXCH01 -MessageTrackingLogEnabled $true

Get-SendConnector | Format-Table Name,ProtocolLoggingLevel
Set-SendConnector "Internet Send" -ProtocolLoggingLevel Verbose
Get-ReceiveConnector "EXCH01\Default Frontend EXCH01" | Format-List ProtocolLoggingLevel
Set-ReceiveConnector "EXCH01\Default Frontend EXCH01" -ProtocolLoggingLevel Verbose
```
