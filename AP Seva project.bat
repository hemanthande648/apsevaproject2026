@echo off
echo ========================================
echo   AP Seva Portal - Complete Project Zip
echo ========================================
echo.
echo This will create a zip file with all project files
echo (excluding node_modules, venv, etc.)
echo.

REM Check if PowerShell is available
powershell -Command "& {Get-Host}" >nul 2>&1
if errorlevel 1 (
    echo ERROR: PowerShell is required to run this script.
    echo Please use create-full-project-zip.ps1 instead.
    pause
    exit /b 1
)

echo Running PowerShell script...
echo.

powershell -ExecutionPolicy Bypass -File "%~dp0create-full-project-zip.ps1"

pause

