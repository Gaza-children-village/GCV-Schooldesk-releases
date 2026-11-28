#Requires -RunAsAdministrator
<#
.SYNOPSIS
    Makes this computer trust installers signed by Gaza Children Village (GCV Staff Attendance).

.DESCRIPTION
    Adds the GCV code-signing root certificate to the computer's Trusted Root Certification Authorities, after
    checking that it is exactly GCV's certificate (fingerprints written below). Run once per computer, as
    administrator, before installing the app. Running it again does nothing.

    The certificate is public. Its private key never leaves GCV's server.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\setup-gcv-root.ps1
#>
[CmdletBinding()]
param(
    # A gcv-root.crt to use instead of downloading it (for computers without internet).
    [string] $CertificatePath
)

$ErrorActionPreference = 'Stop'

# GCV Code Signing Root, valid 2026-11-26 to 2036-11-23. Both fingerprints must match.
$ExpectedThumbprint = '73A58EA9159E400E9782F89A8939C076F1E941DD'
$ExpectedSha256 = 'AE7F0836101F1D0B4432CAB1A548558BCCB8D18788A7D2860BD93E75BF4A5C44'
$DownloadUrl = 'https://gaza-children-village.github.io/GCV-Schooldesk-releases/it/gcv-root.crt'

function Stop-WithError([string] $Message) {
    Write-Host ''
    Write-Host "FAILED: $Message" -ForegroundColor Red
    Write-Host 'Nothing was changed on this computer.' -ForegroundColor Red
    exit 1
}

# 1. The certificate: given, next to this script, or downloaded.
if (-not $CertificatePath) {
    $besideScript = Join-Path $PSScriptRoot 'gcv-root.crt'
    if (Test-Path $besideScript) {
        $CertificatePath = $besideScript
    } else {
        $CertificatePath = Join-Path $env:TEMP 'gcv-root.crt'
        Write-Host "Downloading the GCV root certificate from $DownloadUrl"
        try {
            [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
            Invoke-WebRequest -Uri $DownloadUrl -OutFile $CertificatePath -UseBasicParsing
        } catch {
            Stop-WithError "Could not download the certificate ($($_.Exception.Message)). Copy gcv-root.crt next to this script and run it again."
        }
    }
}
if (-not (Test-Path $CertificatePath)) {
    Stop-WithError "No certificate at $CertificatePath."
}

# 2. It must be exactly GCV's root.
try {
    $certificate = New-Object System.Security.Cryptography.X509Certificates.X509Certificate2 -ArgumentList (Resolve-Path $CertificatePath).Path
} catch {
    Stop-WithError "$CertificatePath is not a certificate."
}
$sha256 = [System.Security.Cryptography.SHA256]::Create()
$actualSha256 = ([System.BitConverter]::ToString($sha256.ComputeHash($certificate.RawData))).Replace('-', '')

Write-Host ''
Write-Host "Certificate : $($certificate.Subject)"
Write-Host "Valid       : $($certificate.NotBefore.ToString('yyyy-MM-dd')) to $($certificate.NotAfter.ToString('yyyy-MM-dd'))"
Write-Host "SHA-1       : $($certificate.Thumbprint)"
Write-Host "SHA-256     : $actualSha256"

if ($certificate.Thumbprint -ne $ExpectedThumbprint -or $actualSha256 -ne $ExpectedSha256) {
    Stop-WithError 'This is not the GCV root certificate (the fingerprints do not match). Do not install it; contact the administration.'
}

# 3. Trust it, once.
$store = 'Cert:\LocalMachine\Root'
if (Get-ChildItem $store | Where-Object { $_.Thumbprint -eq $ExpectedThumbprint }) {
    Write-Host ''
    Write-Host 'Already trusted on this computer. Nothing to do.' -ForegroundColor Green
    exit 0
}

Import-Certificate -FilePath (Resolve-Path $CertificatePath).Path -CertStoreLocation $store | Out-Null

if (-not (Get-ChildItem $store | Where-Object { $_.Thumbprint -eq $ExpectedThumbprint })) {
    Stop-WithError 'Windows did not add the certificate.'
}

Write-Host ''
Write-Host 'Done: this computer now trusts installers signed by Gaza Children Village.' -ForegroundColor Green
Write-Host 'Install GCV Staff Attendance now; the publisher shows as "Gaza Children Village".'
exit 0
