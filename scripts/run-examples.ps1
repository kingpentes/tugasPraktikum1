param(
    [string]$Repository = "pzn",
    [string]$Tag = "1.0.0"
)

$ErrorActionPreference = "Stop"

$nonWebExamples = @("command", "add", "copy", "ignore")

foreach ($name in $nonWebExamples) {
    $image = "${Repository}/${name}:${Tag}"
    Write-Host "docker run --rm $image" -ForegroundColor Cyan
    & docker run --rm $image
}

Write-Host "docker image inspect ${Repository}/label:${Tag}" -ForegroundColor Cyan
& docker image inspect "${Repository}/label:${Tag}"

Write-Host ""
Write-Host "Contoh aplikasi web dijalankan manual agar terminal tidak tertahan:" -ForegroundColor Yellow
Write-Host "docker run --rm -p 8080:8080 ${Repository}/expose:${Tag}"
Write-Host "docker run --rm -p 9090:9090 --env APP_PORT=9090 ${Repository}/env:${Tag}"
Write-Host "docker run --rm -p 8080:8080 -v pzn-logs:/logs ${Repository}/volume:${Tag}"
Write-Host "docker run --rm -p 8080:8080 ${Repository}/workdir:${Tag}"
Write-Host "docker run --rm -p 8080:8080 ${Repository}/user:${Tag}"
Write-Host "docker run --rm -p 8080:8080 ${Repository}/argument-env:${Tag}"
Write-Host "docker run -d --name pzn-health -p 8080:8080 ${Repository}/healthcheck:${Tag}"
Write-Host "docker run --rm -p 8080:8080 ${Repository}/entrypoint:${Tag}"
Write-Host "docker run --rm -p 8080:8080 ${Repository}/multi-stage:${Tag}"
