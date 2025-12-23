@echo off
title Creating AP Seva Portal ZIP
echo ============================================================
echo   Creating Complete ZIP Package
echo ============================================================
echo.

cd /d "%~dp0"

REM Remove old zip if exists
if exist "..\AP-Seva-Portal-Complete.zip" del "..\AP-Seva-Portal-Complete.zip"

echo Creating ZIP file...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
"$projectPath = '%~dp0'; ^
$zipPath = '%~dp0..\AP-Seva-Portal-Complete.zip'; ^
$excludeDirs = @('node_modules', 'venv', '__pycache__', '.git', 'uploads'); ^
$files = Get-ChildItem -Path $projectPath -Recurse -File | Where-Object { ^
    $relPath = $_.FullName.Substring($projectPath.Length); ^
    $exclude = $false; ^
    foreach ($dir in $excludeDirs) { if ($relPath -like '*\' + $dir + '\*' -or $relPath -like $dir + '\*') { $exclude = $true; break } }; ^
    -not $exclude -and $_.Name -notmatch '\.pyc$|\.log$' ^
}; ^
Write-Host ('Found ' + $files.Count + ' files to zip'); ^
$tempDir = $env:TEMP + '\ap-seva-zip'; ^
if (Test-Path $tempDir) { Remove-Item $tempDir -Recurse -Force }; ^
New-Item -ItemType Directory -Path $tempDir | Out-Null; ^
$files | ForEach-Object { ^
    $relPath = $_.FullName.Substring($projectPath.Length).TrimStart('\'); ^
    $dest = Join-Path $tempDir $relPath; ^
    $destDir = Split-Path $dest -Parent; ^
    if (-not (Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }; ^
    Copy-Item $_.FullName -Destination $dest -Force ^
}; ^
Write-Host 'Compressing...'; ^
Compress-Archive -Path ($tempDir + '\*') -DestinationPath $zipPath -Force; ^
Remove-Item $tempDir -Recurse -Force; ^
$size = (Get-Item $zipPath).Length / 1MB; ^
Write-Host ''; ^
Write-Host '========================================'; ^
Write-Host '   ZIP FILE CREATED SUCCESSFULLY!'; ^
Write-Host '========================================'; ^
Write-Host ''; ^
Write-Host ('Location: ' + $zipPath); ^
Write-Host ('Size: ' + [math]::Round($size, 2) + ' MB'); ^
Write-Host ''; ^
Start-Process explorer.exe -ArgumentList '/select,''"' + $zipPath + '"'"

echo.
echo ZIP file created at:
echo %~dp0..\AP-Seva-Portal-Complete.zip
echo.
pause


