@echo off
title Create AccessEase Desktop Shortcut
set SCRIPT_DIR=%~dp0
echo Creating fresh AccessEase shortcut on your Desktop...

powershell -NoProfile -ExecutionPolicy Bypass -Command "$desktop = [Environment]::GetFolderPath('Desktop'); if (-not (Test-Path $desktop)) { $desktop = Join-Path $env:USERPROFILE 'Desktop' }; if (-not (Test-Path $desktop)) { $desktop = Join-Path $env:USERPROFILE 'OneDrive\Desktop' }; $lnk = Join-Path $desktop 'AccessEase.lnk'; if (Test-Path $lnk) { Remove-Item $lnk -Force -ErrorAction SilentlyContinue }; $wsh = New-Object -ComObject WScript.Shell; $sc = $wsh.CreateShortcut($lnk); $sc.TargetPath = '%SCRIPT_DIR%AccessEase.bat'; $sc.WorkingDirectory = '%SCRIPT_DIR%'; $sc.IconLocation = '%SCRIPT_DIR%assets\AccessEase_Icon.ico'; $sc.Description = 'AccessEase - Accessibility Assistant'; $sc.Save()"

echo.
echo =========================================================
echo  SUCCESS: 'AccessEase' shortcut updated on your Desktop!
echo =========================================================
echo.
timeout /t 3 >nul
