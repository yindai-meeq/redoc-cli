#!/usr/bin/env pwsh
# Local CI script - mirrors .github/workflows/docker-smoke-test.yml
$ErrorActionPreference = "Stop"

$Root    = Split-Path -Parent $PSScriptRoot   # repo root
$Fixture = Join-Path $PSScriptRoot "fixtures\sample.yaml"
$Work    = Join-Path $Root "work"

function Step($num, $label) {
    Write-Host ""
    Write-Host "=== [$num] $label ===" -ForegroundColor Cyan
}

# --------------------------------------------------
# [1/4] Checkout - skip (already on local filesystem)
# --------------------------------------------------
Step "1/4" "Checkout (local: skip)"
Write-Host "Working directory: $Root"

# --------------------------------------------------
# [2/4] Docker image build
# --------------------------------------------------
Step "2/4" "Docker image build"
Push-Location $Root
docker build -t redoc-cli .
Pop-Location

# --------------------------------------------------
# [3/4] Run HTML generation (smoke test)
# --------------------------------------------------
Step "3/4" "Run HTML generation (smoke test)"
Copy-Item $Fixture (Join-Path $Work "sample.yaml") -Force
docker run --rm `
    --mount "type=bind,source=$Work,target=/work" `
    redoc-cli

# --------------------------------------------------
# [4/4] Verify generated HTML exists
# --------------------------------------------------
Step "4/4" "Verify generated HTML exists"
$Output = Join-Path $Work "sample.html"
if (Test-Path $Output) {
    Write-Host "OK: $Output" -ForegroundColor Green
} else {
    Write-Host "FAIL: $Output not found" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "All steps passed." -ForegroundColor Green

