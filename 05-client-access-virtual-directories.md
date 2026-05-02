# 05 - Client Access and Virtual Directories

## Virtual directory inventory

```powershell
Get-OwaVirtualDirectory | Format-Table Server,InternalUrl,ExternalUrl -Auto
Get-EcpVirtualDirectory | Format-Table Server,InternalUrl,ExternalUrl -Auto
Get-WebServicesVirtualDirectory | Format-Table Server,InternalUrl,ExternalUrl -Auto
Get-MapiVirtualDirectory | Format-Table Server,InternalUrl,ExternalUrl -Auto
Get-ActiveSyncVirtualDirectory | Format-Table Server,InternalUrl,ExternalUrl -Auto
Get-OabVirtualDirectory | Format-Table Server,InternalUrl,ExternalUrl -Auto
Get-OutlookAnywhere | Format-Table Server,InternalHostname,ExternalHostname -Auto
```

## Configure URLs

```powershell
Set-OwaVirtualDirectory "EXCH01\owa (Default Web Site)" -InternalUrl https://mail.contoso.com/owa -ExternalUrl https://mail.contoso.com/owa
Set-EcpVirtualDirectory "EXCH01\ecp (Default Web Site)" -InternalUrl https://mail.contoso.com/ecp -ExternalUrl https://mail.contoso.com/ecp
Set-WebServicesVirtualDirectory "EXCH01\EWS (Default Web Site)" -InternalUrl https://mail.contoso.com/EWS/Exchange.asmx -ExternalUrl https://mail.contoso.com/EWS/Exchange.asmx
Set-MapiVirtualDirectory "EXCH01\mapi (Default Web Site)" -InternalUrl https://mail.contoso.com/mapi -ExternalUrl https://mail.contoso.com/mapi
Set-ActiveSyncVirtualDirectory "EXCH01\Microsoft-Server-ActiveSync (Default Web Site)" -InternalUrl https://mail.contoso.com/Microsoft-Server-ActiveSync -ExternalUrl https://mail.contoso.com/Microsoft-Server-ActiveSync
Set-OabVirtualDirectory "EXCH01\OAB (Default Web Site)" -InternalUrl https://mail.contoso.com/OAB -ExternalUrl https://mail.contoso.com/OAB
Set-OutlookAnywhere -Identity "EXCH01\Rpc (Default Web Site)" -InternalHostname mail.contoso.com -ExternalHostname mail.contoso.com -InternalClientsRequireSsl $true -ExternalClientsRequireSsl $true
```

## Autodiscover and Outlook

```powershell
Get-ClientAccessService | Format-Table Name,AutoDiscoverServiceInternalUri -Auto
Set-ClientAccessService EXCH01 -AutoDiscoverServiceInternalUri https://autodiscover.contoso.com/Autodiscover/Autodiscover.xml
Test-OutlookConnectivity
Test-WebServicesConnectivity -MailboxCredential (Get-Credential) -TrustAnySSLCertificate
```

## Certificates

```powershell
Get-ExchangeCertificate | Format-Table Thumbprint,Subject,Services,NotAfter -Auto
New-ExchangeCertificate -GenerateRequest -SubjectName "c=PH, o=Contoso, cn=mail.contoso.com" -DomainName mail.contoso.com,autodiscover.contoso.com -PrivateKeyExportable $true -Path C:\Temp\mail_contoso.req
Import-ExchangeCertificate -FileData ([System.IO.File]::ReadAllBytes("C:\Temp\cert.cer"))
Enable-ExchangeCertificate -Thumbprint ABCD1234 -Services IIS,SMTP
Remove-ExchangeCertificate -Thumbprint ABCD1234 -Confirm:$false
```
