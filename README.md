# Exchange Server Administration Cmdlets

GitHub-ready Exchange Server 2019 / Exchange Server Subscription Edition (SE) administration cmdlet reference and starter scripts.

> Scope: On-premises Exchange Server 2019 and newer on-prem versions such as Exchange Server SE. Some cmdlets also exist in Exchange Online, but examples here are written for Exchange Management Shell / on-prem administration.

## Important notes

- Run destructive commands with `-WhatIf` first when supported.
- Run Exchange cmdlets from the **Exchange Management Shell** or a supported remote PowerShell session.
- Exchange Server 2019 / SE use Windows PowerShell, not PowerShell Core.
- Always test scripts in a lab before production.
- Replace sample names, servers, domains, databases, OUs, and SMTP addresses.

## Repository layout

```text
.
├── README.md
├── docs/
│   ├── 00-connect-and-health.md
│   ├── 01-recipients-mailboxes.md
│   ├── 02-groups-permissions.md
│   ├── 03-mail-flow-transport.md
│   ├── 04-databases-dag-ha.md
│   ├── 05-client-access-virtual-directories.md
│   ├── 06-compliance-logging.md
│   ├── 07-troubleshooting.md
│   └── 99-quick-reference.md
└── scripts/
    ├── Connect-ExchangeOnPrem.ps1
    ├── Daily-ExchangeHealthCheck.ps1
    ├── Export-ExchangeInventory.ps1
    ├── Search-MessageTracking.ps1
    └── Safe-MailboxPermissionAudit.ps1
```

## Fast start

```powershell
# Open Exchange Management Shell as admin
Get-ExchangeServer | Format-Table Name,AdminDisplayVersion,ServerRole -Auto

# Health check
.\scripts\Daily-ExchangeHealthCheck.ps1 -OutputPath .\reports

# Export inventory
.\scripts\Export-ExchangeInventory.ps1 -OutputPath .\reports

# Search message tracking
.\scripts\Search-MessageTracking.ps1 -Sender user@contoso.com -Start (Get-Date).AddHours(-24) -End (Get-Date)
```

## Official Microsoft references

- Exchange Management Shell overview: https://learn.microsoft.com/en-us/powershell/exchange/exchange-management-shell
- Exchange PowerShell module reference: https://learn.microsoft.com/en-us/powershell/module/exchangepowershell/
- Exchange Server build numbers: https://learn.microsoft.com/en-us/exchange/new-features/build-numbers-and-release-dates
- Exchange Server supportability matrix: https://learn.microsoft.com/en-us/exchange/plan-and-deploy/supportability-matrix
