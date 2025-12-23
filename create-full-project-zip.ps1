# AP Seva Portal - Complete Project Zip Creator
# This script creates a zip file with all project files (excluding node_modules, venv, etc.)

$ErrorActionPreference = "Stop"

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  AP Seva Portal - Project Zip Creator" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

$projectRoot = $PSScriptRoot
$zipFileName = "AP-Seva-Portal-Complete-$(Get-Date -Format 'yyyy-MM-dd-HHmmss').zip"
$zipPath = Join-Path $projectRoot $zipFileName

Write-Host "Creating zip file: $zipFileName" -ForegroundColor Yellow
Write-Host ""

# Files and folders to include
$includePatterns = @(
    "*.py",
    "*.js",
    "*.jsx",
    "*.json",
    "*.md",
    "*.txt",
    "*.css",
    "*.html",
    "*.yml",
    "*.yaml",
    "*.json",
    "*.bat",
    "*.ps1",
    "*.sh",
    "*.env.example",
    "*.gitignore",
    "*.dockerignore",
    "Dockerfile*",
    "*.config.js",
    "*.config.ts",
    "vite.config.*",
    "package*.json",
    "requirements.txt",
    "Procfile",
    "runtime.txt",
    "vercel.json",
    "railway.json",
    "render.yaml",
    "docker-compose.yml"
)

# Directories to include (excluding node_modules, venv, etc.)
$includeDirs = @(
    "backend",
    "frontend",
    "frontend/src",
    "frontend/public",
    "backend/uploads"
)

# Files and folders to exclude
$excludePatterns = @(
    "node_modules",
    "__pycache__",
    "*.pyc",
    "*.pyo",
    "*.pyd",
    ".Python",
    "venv",
    "env",
    ".venv",
    "ENV",
    ".git",
    ".vscode",
    ".idea",
    "dist",
    "build",
    "*.egg-info",
    ".pytest_cache",
    "coverage",
    ".DS_Store",
    "Thumbs.db",
    "*.log",
    "uploads/*.pdf",
    "uploads/*.jpg",
    "uploads/*.png",
    ".vercel",
    ".env",
    ".env.local"
)

Write-Host "Collecting files..." -ForegroundColor Green

# Create temporary directory for zip contents
$tempDir = Join-Path $env:TEMP "ap-seva-zip-$(Get-Date -Format 'yyyyMMddHHmmss')"
New-Item -ItemType Directory -Path $tempDir -Force | Out-Null

try {
    # Copy backend files
    Write-Host "  Copying backend files..." -ForegroundColor Gray
    $backendSource = Join-Path $projectRoot "backend"
    $backendDest = Join-Path $tempDir "backend"
    if (Test-Path $backendSource) {
        Copy-Item -Path $backendSource -Destination $backendDest -Recurse -Force
        
        # Remove excluded items from backend
        Get-ChildItem -Path $backendDest -Recurse -Force | Where-Object {
            $item = $_
            $shouldExclude = $false
            foreach ($pattern in $excludePatterns) {
                if ($item.FullName -like "*\$pattern" -or $item.FullName -like "*\$pattern\*") {
                    $shouldExclude = $true
                    break
                }
            }
            if ($shouldExclude) {
                Remove-Item -Path $item.FullName -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
        
        # Create empty uploads directory with .gitkeep
        $uploadsDir = Join-Path $backendDest "uploads"
        if (-not (Test-Path $uploadsDir)) {
            New-Item -ItemType Directory -Path $uploadsDir -Force | Out-Null
        }
        $gitkeep = Join-Path $uploadsDir ".gitkeep"
        if (-not (Test-Path $gitkeep)) {
            New-Item -ItemType File -Path $gitkeep -Force | Out-Null
        }
    }
    
    # Copy frontend files
    Write-Host "  Copying frontend files..." -ForegroundColor Gray
    $frontendSource = Join-Path $projectRoot "frontend"
    $frontendDest = Join-Path $tempDir "frontend"
    if (Test-Path $frontendSource) {
        Copy-Item -Path $frontendSource -Destination $frontendDest -Recurse -Force
        
        # Remove excluded items from frontend
        Get-ChildItem -Path $frontendDest -Recurse -Force | Where-Object {
            $item = $_
            $shouldExclude = $false
            foreach ($pattern in $excludePatterns) {
                if ($item.FullName -like "*\$pattern" -or $item.FullName -like "*\$pattern\*") {
                    $shouldExclude = $true
                    break
                }
            }
            if ($shouldExclude) {
                Remove-Item -Path $item.FullName -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
    }
    
    # Copy root level files
    Write-Host "  Copying root files..." -ForegroundColor Gray
    Get-ChildItem -Path $projectRoot -File | Where-Object {
        $file = $_
        $include = $false
        foreach ($pattern in $includePatterns) {
            if ($file.Name -like $pattern) {
                $include = $true
                break
            }
        }
        $include
    } | ForEach-Object {
        Copy-Item -Path $_.FullName -Destination $tempDir -Force
    }
    
    # Copy documentation files
    $docFiles = @("README.md", "DEPLOYMENT.md", "QUICK_DEPLOY.md", "README_DEPLOYMENT.md", "TROUBLESHOOTING.md", "START_HERE.md", "QUICKSTART.md", "FLOW_DIAGRAM.md")
    foreach ($doc in $docFiles) {
        $docPath = Join-Path $projectRoot $doc
        if (Test-Path $docPath) {
            Copy-Item -Path $docPath -Destination $tempDir -Force
        }
    }
    
    Write-Host ""
    Write-Host "Creating zip archive..." -ForegroundColor Green
    
    # Create zip file
    if (Test-Path $zipPath) {
        Remove-Item -Path $zipPath -Force
    }
    
    Compress-Archive -Path "$tempDir\*" -DestinationPath $zipPath -CompressionLevel Optimal -Force
    
    $zipSize = (Get-Item $zipPath).Length / 1MB
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "  Zip file created successfully!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "File: $zipFileName" -ForegroundColor Cyan
    Write-Host "Size: $([math]::Round($zipSize, 2)) MB" -ForegroundColor Cyan
    Write-Host "Location: $zipPath" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "The zip file contains:" -ForegroundColor Yellow
    Write-Host "  ✓ All source code (Python, React, JSX)" -ForegroundColor White
    Write-Host "  ✓ Configuration files" -ForegroundColor White
    Write-Host "  ✓ Documentation" -ForegroundColor White
    Write-Host "  ✓ Deployment configs" -ForegroundColor White
    Write-Host "  ✓ Docker files" -ForegroundColor White
    Write-Host ""
    Write-Host "Excluded:" -ForegroundColor Yellow
    Write-Host "  ✗ node_modules" -ForegroundColor Gray
    Write-Host "  ✗ venv/__pycache__" -ForegroundColor Gray
    Write-Host "  ✗ Build artifacts" -ForegroundColor Gray
    Write-Host "  ✗ Environment files (.env)" -ForegroundColor Gray
    Write-Host ""
    
    # Open folder
    $openFolder = Read-Host "Open folder containing zip file? (Y/N)"
    if ($openFolder -eq "Y" -or $openFolder -eq "y") {
        Start-Process "explorer.exe" -ArgumentList "/select,`"$zipPath`""
    }
    
} finally {
    # Cleanup temp directory
    if (Test-Path $tempDir) {
        Remove-Item -Path $tempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}

Write-Host ""
Write-Host "Done! Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

