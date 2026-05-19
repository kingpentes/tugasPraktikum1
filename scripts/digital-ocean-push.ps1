param(
    [Parameter(Mandatory = $true)]
    [string]$RegistryName,

    [string]$LocalImage = "pzn/multi-stage:1.0.0",
    [string]$RemoteName = "multi-stage",
    [string]$Tag = "1.0.0",
    [string]$ConfigDir = ".docker-digital-ocean"
)

$ErrorActionPreference = "Stop"

$configPath = Join-Path $ConfigDir "config.json"
if (-not (Test-Path $configPath)) {
    throw "Credential tidak ditemukan. Simpan credential DigitalOcean sebagai $configPath"
}

$remoteImage = "registry.digitalocean.com/${RegistryName}/${RemoteName}:${Tag}"

Write-Host "docker image tag $LocalImage $remoteImage" -ForegroundColor Cyan
& docker image tag $LocalImage $remoteImage

Write-Host "docker --config $ConfigDir push $remoteImage" -ForegroundColor Cyan
& docker --config $ConfigDir push $remoteImage
