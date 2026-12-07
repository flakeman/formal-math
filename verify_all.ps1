$ErrorActionPreference = "Stop"
$projects = @(
    "sheaf-complexity-toy",
    "ac0-parity-obstruction",
    "sheaf-circuit-obstruction",
    "sheaf-gluing-rank",
    "dag-markov-bound",
    "orbit-symmetry-toy",
    "hybrid-sheaf-orbit",
    "economic-uncertainty-bound"
)

$root = Split-Path -Parent $MyInvocation.MyCommand.Path

foreach ($p in $projects) {
    Write-Host "=== Verifying $p ===" -ForegroundColor Cyan
    $dir = Join-Path $root $p
    Push-Location $dir
    $out = lake build 2>&1 | Out-String
    if ($LASTEXITCODE -ne 0 -or $out -match "uses 'sorry'") {
        Pop-Location
        Write-Host $out
        Write-Error "FAILED: lake build failed or used sorry in $p"
        exit 1
    }
    Pop-Location
    Write-Host "[OK] $p verified (0 sorry)." -ForegroundColor Green
}

Write-Host "`nALL 4 PROJECTS VERIFIED SUCCESSFULLY." -ForegroundColor Green
