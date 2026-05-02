# 99 - Quick Reference

## Top daily commands

```powershell
Get-ExchangeServer
Get-ServerHealth EXCH01 | ? AlertValue -ne Healthy
Test-ServiceHealth EXCH01
Get-MailboxDatabase -Status
Get-MailboxDatabaseCopyStatus *
Get-Queue
Get-TransportService
Get-MessageTrackingLog
Get-MailboxStatistics
Get-DistributionGroupMember
Get-RecipientPermission
Get-MailboxPermission
Get-AdminAuditLogConfig
Search-AdminAuditLog
Get-ExchangeCertificate
Get-OwaVirtualDirectory
Get-ClientAccessService
```

## High-risk commands: use carefully

```powershell
Remove-Mailbox
Disable-Mailbox
Remove-DistributionGroup
Remove-MailboxDatabase
Dismount-Database
Remove-Message
Remove-TransportRule
Remove-ExchangeCertificate
```

## Recommended habit

```powershell
# Check first
Get-Mailbox user@contoso.com | Format-List *

# Preview when available
Set-Mailbox user@contoso.com -HiddenFromAddressListsEnabled $true -WhatIf

# Then run exact command
Set-Mailbox user@contoso.com -HiddenFromAddressListsEnabled $true
```
