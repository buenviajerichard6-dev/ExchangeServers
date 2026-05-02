# 02 - Groups, Delegation, and RBAC

## Distribution groups

```powershell
Get-DistributionGroup -ResultSize Unlimited
New-DistributionGroup -Name "IT Alerts" -Alias ITAlerts -PrimarySmtpAddress italerts@contoso.com
Set-DistributionGroup "IT Alerts" -RequireSenderAuthenticationEnabled $false
Remove-DistributionGroup "IT Alerts" -Confirm:$false

Get-DistributionGroupMember "IT Alerts"
Add-DistributionGroupMember "IT Alerts" -Member jsmith
Remove-DistributionGroupMember "IT Alerts" -Member jsmith -Confirm:$false
Update-DistributionGroupMember "IT Alerts" -Members jsmith,adoe
```

## Dynamic distribution groups

```powershell
New-DynamicDistributionGroup -Name "All Mailbox Users" -RecipientFilter "RecipientTypeDetails -eq 'UserMailbox'"
Get-DynamicDistributionGroup "All Mailbox Users"
Get-Recipient -RecipientPreviewFilter (Get-DynamicDistributionGroup "All Mailbox Users").RecipientFilter
Set-DynamicDistributionGroup "All Mailbox Users" -HiddenFromAddressListsEnabled $true
```

## Mail-enabled security groups

```powershell
Enable-DistributionGroup -Identity "CONTOSO\SecurityGroup01"
Disable-DistributionGroup -Identity "SecurityGroup01" -Confirm:$false
```

## Send As / Send on Behalf / Full Access for groups

```powershell
Add-RecipientPermission "IT Alerts" -Trustee jsmith -AccessRights SendAs -Confirm:$false
Get-RecipientPermission "IT Alerts"

Set-DistributionGroup "IT Alerts" -GrantSendOnBehalfTo jsmith
Get-DistributionGroup "IT Alerts" | Format-List GrantSendOnBehalfTo
```

## RBAC role groups

```powershell
Get-RoleGroup
Get-RoleGroupMember "Organization Management"
Add-RoleGroupMember "Recipient Management" -Member jsmith
Remove-RoleGroupMember "Recipient Management" -Member jsmith -Confirm:$false

Get-ManagementRole
Get-ManagementRoleAssignment -RoleAssignee jsmith
New-RoleGroup -Name "Helpdesk Mailbox Admins" -Roles "Mail Recipients","Mail Recipient Creation" -Members jsmith
```
