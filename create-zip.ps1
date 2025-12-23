# Create ZIP file of AP Seva Portal Project
$projectPath = $PSScriptRoot
$zipPath = Join-Path $projectPath "AP-Seva-Portal-Complete-$(Get-Date -Format 'yyyy-MM-dd-HHmmss').zip"

Write-Host "Creating ZIP file of AP Seva Portal Project..."
Write-Host "Source: $projectPath"
Write-Host "Destination: $zipPath"
Write-Host ""

# Remove existing zip if it exists
if (Test-Path $zipPath) {
    Remove-Item $zipPath -Force
    Write-Host "Removed existing ZIP file"
}

# Files and folders to exclude
$excludePatterns = @(
    "node_modules",
    "venv",
    "__pycache__",
    ".git",
    "uploads\*",
    "*.pyc",
    "*.log",
    ".DS_Store",
    "Thumbs.db"
)

# Get all files to include
$filesToZip = Get-ChildItem -Path $projectPath -Recurse -File | Where-Object {
    $file = $_
    $relativePath = $file.FullName.Substring($projectPath.Length + 1)
    $shouldExclude = $false
    
    foreach ($pattern in $excludePatterns) {
        if ($relativePath -like "*$pattern*" -or $file.Name -like $pattern) {
            $shouldExclude = $true
            break
        }
    }
    
    -not $shouldExclude
}

Write-Host "Found $($filesToZip.Count) files to include"
Write-Host ""

# Create ZIP file
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::Open($zipPath, [System.IO.Compression.ZipArchiveMode]::Create)

$count = 0
foreach ($file in $filesToZip) {
    $relativePath = $file.FullName.Substring($projectPath.Length + 1)
    [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $file.FullName, $relativePath) | Out-Null
    $count++
    if ($count % 50 -eq 0) {
        Write-Host "  Added $count files..."
    }
}

$zip.Dispose()

Write-Host ""
Write-Host "========================================"
Write-Host "   ZIP FILE CREATED SUCCESSFULLY!"
Write-Host "========================================"
Write-Host ""
Write-Host "Location: $zipPath"
Write-Host "Files included: $count"
Write-Host ""
Write-Host "The ZIP file is ready for download!"
Write-Host ""

# Get file size
$zipSize = (Get-Item $zipPath).Length / 1MB
Write-Host "File size: $([math]::Round($zipSize, 2)) MB"
Write-Host ""

# Open the folder containing the zip
Start-Process "explorer.exe" -ArgumentList "/select,`"$zipPath`""


