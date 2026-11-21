@echo off
title AccessEase - Accessibility Assistant
cd /d "%~dp0"

where python >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    python desktop_app.py
    if %ERRORLEVEL% NEQ 0 pause
    exit /b
)

where py >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    py desktop_app.py
    if %ERRORLEVEL% NEQ 0 pause
    exit /b
)

echo [ERROR] Python was not found in your system PATH.
pause
