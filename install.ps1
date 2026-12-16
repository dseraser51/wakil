# Wakil Terminal Agent 2.0.4 - one-line installer
# Developer: Atef Belhadi (c) 2026 - All rights reserved
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

$ExeUrl  = 'https://github.com/dseraser51/wakil/releases/latest/download/wakil.exe'
$Sha256  = '129cba659b84982ed6fa9b4fc1d464541f044e22fbd27dc7a90fdb100eb6eb5e'
$Version = '2.0.4'

Write-Host ''
Write-Host "  WAKIL Terminal Agent $Version" -ForegroundColor Yellow
Write-Host '  Developer: Atef Belhadi (c) 2026' -ForegroundColor DarkYellow
Write-Host ''
Write-Host 'Downloading wakil.exe ...' -ForegroundColor Cyan

$tmp = Join-Path $env:TEMP 'wakil-download.exe'
Invoke-WebRequest -Uri $ExeUrl -OutFile $tmp -UseBasicParsing

$hash = (Get-FileHash -Path $tmp -Algorithm SHA256).Hash.ToLower()
if ($hash -ne $Sha256) {
    Remove-Item $tmp -Force -ErrorAction SilentlyContinue
    Write-Host 'ERROR: downloaded file failed the integrity check. Aborting.' -ForegroundColor Red
    return
}
Write-Host 'Integrity check OK.' -ForegroundColor Green

& $tmp install
$code = $LASTEXITCODE
Remove-Item $tmp -Force -ErrorAction SilentlyContinue

if ($code -ne 0) {
    Write-Host 'Install did not finish. Please try again.' -ForegroundColor Red
    return
}

Write-Host ''
Write-Host 'Wakil is installed.' -ForegroundColor Green
Write-Host 'Open a NEW terminal and type:  Wakil' -ForegroundColor Yellow
Write-Host 'Then add your provider and API key inside Wakil with:  /provider add' -ForegroundColor Cyan
Write-Host ''
