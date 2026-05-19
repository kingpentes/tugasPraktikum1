param(
    [string]$Repository = "pzn",
    [string]$Tag = "1.0.0"
)

$ErrorActionPreference = "Stop"

$examples = @(
    @{ Name = "from"; Options = @() },
    @{ Name = "run"; Options = @("--progress=plain", "--no-cache") },
    @{ Name = "command"; Options = @() },
    @{ Name = "label"; Options = @() },
    @{ Name = "add"; Options = @() },
    @{ Name = "copy"; Options = @() },
    @{ Name = "ignore"; Options = @() },
    @{ Name = "expose"; Options = @() },
    @{ Name = "env"; Options = @() },
    @{ Name = "volume"; Options = @() },
    @{ Name = "workdir"; Options = @() },
    @{ Name = "user"; Options = @() },
    @{ Name = "argument"; Options = @("--build-arg", "app=server") },
    @{ Name = "argument-env"; Options = @("--build-arg", "app=server") },
    @{ Name = "healthcheck"; Options = @() },
    @{ Name = "entrypoint"; Options = @() },
    @{ Name = "multi-stage"; Options = @() }
)

foreach ($example in $examples) {
    $image = "${Repository}/$($example.Name):${Tag}"
    $dockerArgs = @("build") + $example.Options + @("-t", $image, $example.Name)

    Write-Host "docker $($dockerArgs -join ' ')" -ForegroundColor Cyan
    & docker @dockerArgs
}
