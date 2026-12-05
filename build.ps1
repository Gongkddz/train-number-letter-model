# Build the paper: two xelatex passes (the second resolves cross-refs and total pages).
# Usage: ./build.ps1           (from the repository root)
#        ./build.ps1 -Clean    (remove intermediate files first)

param([switch]$Clean)

$ErrorActionPreference = "Stop"
$paper = Join-Path $PSScriptRoot "paper"
Push-Location $paper
try {
    if ($Clean) {
        Remove-Item -Force -ErrorAction SilentlyContinue *.aux, *.log, *.out, *.abs, *.synctex.gz
    }
    foreach ($pass in 1..2) {
        Write-Host "[build] xelatex pass $pass" -ForegroundColor Cyan
        & xelatex -interaction=nonstopmode -include-directory=cn-stubs manuscript.tex | Out-Null
        if ($LASTEXITCODE -ne 0) {
            Write-Host "[build] failed, see paper/manuscript.log" -ForegroundColor Red
            exit 1
        }
    }
    Write-Host "[build] done: paper/manuscript.pdf" -ForegroundColor Green
}
finally {
    Pop-Location
}
