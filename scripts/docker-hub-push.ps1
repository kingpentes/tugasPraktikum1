param(
    [Parameter(Mandatory = $true)]
    [string]$Username,

    [string]$LocalImage = "pzn/multi-stage:1.0.0",
    [string]$RemoteName = "multi-stage",
    [string]$Tag = "1.0.0",
    [switch]$Login
)

$ErrorActionPreference = "Stop"

$remoteImage = "${Username}/${RemoteName}:${Tag}"

if ($Login) {
    & docker login -u $Username
}

Write-Host "docker image tag $LocalImage $remoteImage" -ForegroundColor Cyan
& docker image tag $LocalImage $remoteImage

Write-Host "docker image push $remoteImage" -ForegroundColor Cyan
& docker image push $remoteImage
