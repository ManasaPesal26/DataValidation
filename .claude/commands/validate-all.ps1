#Requires -Version 5.0

<#
.SYNOPSIS
Custom Claude Command: validate-all
Runs complete product hierarchy validation (all 4 rules)

.DESCRIPTION
Executes comprehensive validation:
- STEP 1: Coproduct Lines
- STEP 2: Mother-Child SKUs
- STEP 3: Priority Validation
- STEP 4: BOM Activity1 Assignment

Displays all results with QUICK SUMMARY at bottom.

.PARAMETER OutputPath
Path where validation report will be saved
Default: validation_report.txt

.EXAMPLE
validate-all
validate-all -OutputPath "C:\reports\report.txt"
#>

param(
    [string]$OutputPath = "validation_report.txt"
)

# Get script directory
$scriptDir = Split-Path -Parent $MyInvocation.MyCommandPath
$projectRoot = Split-Path -Parent $scriptDir

# Run tabular validation script (best output format)
$validationScript = Join-Path $projectRoot "scripts\Validate-ProductHierarchy-Tabular.ps1"

if (Test-Path $validationScript) {
    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
    Write-Host "║                                                                ║" -ForegroundColor Cyan
    Write-Host "║          🔍 RUNNING COMPLETE VALIDATION (ALL 4 RULES)         ║" -ForegroundColor Cyan
    Write-Host "║                                                                ║" -ForegroundColor Cyan
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
    Write-Host ""

    & $validationScript -OutputPath $OutputPath

    Write-Host ""
    Write-Host "╔════════════════════════════════════════════════════════════════╗" -ForegroundColor Green
    Write-Host "║                                                                ║" -ForegroundColor Green
    Write-Host "║              ✅ VALIDATION COMPLETE!                          ║" -ForegroundColor Green
    Write-Host "║                                                                ║" -ForegroundColor Green
    Write-Host "╚════════════════════════════════════════════════════════════════╝" -ForegroundColor Green
    Write-Host ""
    Write-Host "📄 Report saved to: $OutputPath" -ForegroundColor Green
    Write-Host ""
    Write-Host "✓ STEP 1: Coproduct Lines" -ForegroundColor Green
    Write-Host "✓ STEP 2: Mother-Child SKUs" -ForegroundColor Green
    Write-Host "✓ STEP 3: Priority Validation" -ForegroundColor Green
    Write-Host "✓ STEP 4: BOM Activity1 Validation" -ForegroundColor Green
    Write-Host ""
    Write-Host "Check the QUICK SUMMARY section above for results!" -ForegroundColor Yellow
    Write-Host ""
} else {
    Write-Host "❌ ERROR: Validation script not found at $validationScript" -ForegroundColor Red
    exit 1
}
