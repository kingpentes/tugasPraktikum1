param(
    [string]$Repository = "pzn",
    [string]$Tag = "1.0.0"
)

$ErrorActionPreference = "Stop"

Write-Host "Image Go runtime langsung:" -ForegroundColor Cyan
& docker image ls "${Repository}/expose"

Write-Host ""
Write-Host "Image hasil multi-stage:" -ForegroundColor Cyan
& docker image ls "${Repository}/multi-stage"

Write-Host ""
Write-Host "Untuk perbandingan detail ukuran layer:"
Write-Host "docker image history ${Repository}/expose:${Tag}"
Write-Host "docker image history ${Repository}/multi-stage:${Tag}"
