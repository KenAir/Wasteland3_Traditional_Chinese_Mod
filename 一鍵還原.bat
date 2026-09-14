@echo off
title Wasteland 3 - Traditional Chinese Uninstaller
cd /d "%~dp0"

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0uninstall.ps1"
if errorlevel 1 (
    echo.
    echo [Revert failed or was cancelled.]
    pause
)
