# Simple ZIP creation script
$projectPath = "C:\Users\andeh\OneDrive\Desktop\ap project"
$zipPath = "C:\Users\andeh\OneDrive\Desktop\AP-Seva-Portal-Complete.zip"

Write-Host "Creating ZIP file of AP Seva Portal Project..."
Write-Host ""

# Remove existing zip if it exists
if (Test-Path $zipPath) {
    Remove-Item $zipPath -Force
    Write-Host "Removed existing ZIP file"
}

# Create temp directory for files to zip
$tempDir = "$env:TEMP\ap-seva-zip"
if (Test-Path $tempDir) {
    Remove-Item $tempDir -Recurse -Force
}
New-Item -ItemType Directory -Path $tempDir | Out-Null

Write-Host "Copying files (excluding node_modules, venv, etc.)..."

# Copy files excluding unnecessary directories
$excludeDirs = @("node_modules", "venv", "__pycache__", ".git", "uploads")
$excludeFiles = @("*.pyc", "*.log", ".DS_Store", "Thumbs.db")

Get-ChildItem -Path $projectPath -Recurse -File | Where-Object {
    $file = $_
    $relativePath = $file.FullName.Substring($projectPath.Length + 1)
    $shouldExclude = $false
    
    # Check if file is in excluded directory
    foreach ($excludeDir in $excludeDirs) {
        if ($relativePath -like "*\$excludeDir\*" -or $relativePath -like "$excludeDir\*") {
            $shouldExclude = $true
            break
        }
    }
    
    # Check if file matches exclude pattern
    if (-not $shouldExclude) {
        foreach ($pattern in $excludeFiles) {
            if ($file.Name -like $pattern) {
                $shouldExclude = $true
                break
            }
        }
    }
    
    -not $shouldExclude
} | ForEach-Object {
    $relativePath = $_.FullName.Substring($projectPath.Length + 1)
    $destPath = Join-Path $tempDir $relativePath
    $destDir = Split-Path $destPath -Parent
    if (-not (Test-Path $destDir)) {
        New-Item -ItemType Directory -Path $destDir -Force | Out-Null
    }
    Copy-Item $_.FullName -Destination $destPath -Force
}

Write-Host "Compressing files..."
Compress-Archive -Path "$tempDir\*" -DestinationPath $zipPath -Force

# Cleanup temp directory
Remove-Item $tempDir -Recurse -Force

Write-Host ""
Write-Host "========================================"
Write-Host "   ZIP FILE CREATED SUCCESSFULLY!"
Write-Host "========================================"
Write-Host ""
Write-Host "Location: $zipPath"

# Get file size
$zipSize = (Get-Item $zipPath).Length / 1MB
$fileCount = (Get-ChildItem -Path "$tempDir" -Recurse -File -ErrorAction SilentlyContinue).Count
Write-Host "File size: $([math]::Round($zipSize, 2)) MB"
Write-Host ""
Write-Host "The ZIP file is ready for download!"
Write-Host ""

# Open the folder containing the zip
Start-Process "explorer.exe" -ArgumentList "/select,`"$zipPath`""


