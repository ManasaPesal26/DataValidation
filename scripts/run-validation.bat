@echo off
REM Product Hierarchy and Prioritization Validation Command
REM This batch file runs the PowerShell validation script

setlocal enabledelayedexpansion

echo.
echo ========================================
echo Product Hierarchy Validation
echo ========================================
echo.

cd /d "C:\Users\manasa.reddy.pesal\OneDrive - Accenture\Desktop\09"

REM Run the PowerShell script
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "Validate-ProductHierarchy.ps1"

if %ERRORLEVEL% equ 0 (
    echo.
    echo Validation completed successfully.
) else (
    echo.
    echo Validation completed with errors.
)

pause
