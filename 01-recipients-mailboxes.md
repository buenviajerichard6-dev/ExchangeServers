# 01 - Recipients and Mailboxes

## Recipient discovery

```powershell
Get-Recipient -ResultSize Unlimited
Get-Recipient user@contoso.com | Format-List Name,RecipientType,RecipientTypeDetails,PrimarySmtpAddress
Get-Mailbox -ResultSize Unlimited
Get-User -Identity jsmith
Get-MailUser -ResultSize Unlimited
Get-RemoteMailbox -ResultSize Unlimited
```

## Create / enable mailboxes

```powershell
New-Mailbox -Name "John Smith" -UserPrincipalName john.smith@contoso.com -Password (Read-Host -AsSecureString)
Enable-Mailbox -Identity "CONTOSO\jsmith" -Database DB01
Disable-Mailbox -Identity jsmith -Confirm:$false
Remove-Mailbox -Identity jsmith -WhatIf
```

## Mailbox settings

```powershell
Get-Mailbox jsmith | Format-List DisplayName,PrimarySmtpAddress,EmailAddresses,Database
Set-Mailbox jsmith -PrimarySmtpAddress john.smith@contoso.com
Set-Mailbox jsmith -EmailAddressPolicyEnabled $false
Set-Mailbox jsmith -HiddenFromAddressListsEnabled $true
Set-Mailbox jsmith -MaxSendSize 50MB -MaxReceiveSize 50MB
Set-Mailbox jsmith -ProhibitSendQuota 9GB -ProhibitSendReceiveQuota 10GB -IssueWarningQuota 8GB
```

## Mailbox statistics

```powershell
Get-MailboxStatistics jsmith | Format-List DisplayName,TotalItemSize,ItemCount,LastLogonTime
Get-Mailbox -ResultSize Unlimited | Get-MailboxStatistics | Sort-Object TotalItemSize -Descending
Get-MailboxFolderStatistics jsmith
Get-MailboxDatabase DB01 | Get-MailboxStatistics
```

## Move requests

```powershell
New-MoveRequest -Identity jsmith -TargetDatabase DB02
Get-MoveRequest | Get-MoveRequestStatistics
Resume-MoveRequest jsmith
Suspend-MoveRequest jsmith
Remove-MoveRequest jsmith -Confirm:$false
```

## Mailbox permissions

```powershell
Get-MailboxPermission jsmith
Add-MailboxPermission -Identity shared@contoso.com -User jsmith -AccessRights FullAccess -InheritanceType All
Remove-MailboxPermission -Identity shared@contoso.com -User jsmith -AccessRights FullAccess -Confirm:$false

Get-RecipientPermission shared@contoso.com
Add-RecipientPermission shared@contoso.com -Trustee jsmith -AccessRights SendAs -Confirm:$false
Remove-RecipientPermission shared@contoso.com -Trustee jsmith -AccessRights SendAs -Confirm:$false

Set-Mailbox shared@contoso.com -GrantSendOnBehalfTo jsmith
Set-Mailbox shared@contoso.com -GrantSendOnBehalfTo @{Remove="jsmith"}
```

## Shared, room, and equipment mailboxes

```powershell
New-Mailbox -Shared -Name "HR Shared" -PrimarySmtpAddress hr@contoso.com
New-Mailbox -Room -Name "Room 101" -PrimarySmtpAddress room101@contoso.com
New-Mailbox -Equipment -Name "Projector 01" -PrimarySmtpAddress projector01@contoso.com

Set-CalendarProcessing room101@contoso.com -AutomateProcessing AutoAccept
Get-CalendarProcessing room101@contoso.com
```

## Contacts

```powershell
New-MailContact -Name "Vendor Support" -ExternalEmailAddress vendor@example.com
Set-MailContact "Vendor Support" -HiddenFromAddressListsEnabled $true
Remove-MailContact "Vendor Support" -Confirm:$false
```
