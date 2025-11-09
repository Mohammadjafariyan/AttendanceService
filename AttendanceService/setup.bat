@echo off
:: Check for admin rights
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb runAs"
    exit /b
)

:: If running as admin, run the PowerShell installer
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0install_service.ps1"

pause
