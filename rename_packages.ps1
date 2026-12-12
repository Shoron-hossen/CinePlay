# Script to rename package from io.github.aedev.flow to io.github.cineplay.app

Write-Host "Starting package rename from io.github.aedev.flow to io.github.cineplay.app..." -ForegroundColor Green

# Step 1: Update package declarations in all Kotlin and Java files
Write-Host ""
Write-Host "Step 1: Updating package declarations..." -ForegroundColor Cyan
$ktFiles = Get-ChildItem -Path "app\src", "benchmark\src" -Recurse -Include "*.kt", "*.java" | Where-Object { $_.FullName -notlike "*\build\*" }
$totalFiles = $ktFiles.Count
$updated = 0

foreach ($file in $ktFiles) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $newContent = $content -replace 'package io\.github\.aedev\.flow', 'package io.github.cineplay.app'
    
    if ($content -ne $newContent) {
        Set-Content -Path $file.FullName -Value $newContent -Encoding UTF8 -NoNewline
        $updated++
        if ($updated % 100 -eq 0) {
            Write-Host "  Updated $updated / $totalFiles files..." -ForegroundColor Yellow
        }
    }
}
Write-Host "  Package declarations updated in $updated files" -ForegroundColor Green

# Step 2: Update import statements
Write-Host ""
Write-Host "Step 2: Updating import statements..." -ForegroundColor Cyan
$updated = 0
foreach ($file in $ktFiles) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $newContent = $content -replace 'import io\.github\.aedev\.flow', 'import io.github.cineplay.app'
    
    if ($content -ne $newContent) {
        Set-Content -Path $file.FullName -Value $newContent -Encoding UTF8 -NoNewline
        $updated++
        if ($updated % 100 -eq 0) {
            Write-Host "  Updated $updated / $totalFiles files..." -ForegroundColor Yellow
        }
    }
}
Write-Host "  Import statements updated in $updated files" -ForegroundColor Green

# Step 3: Update XML files
Write-Host ""
Write-Host "Step 3: Updating XML files..." -ForegroundColor Cyan
$xmlFiles = Get-ChildItem -Path "app\src", "benchmark\src" -Recurse -Include "*.xml" | Where-Object { $_.FullName -notlike "*\build\*" }
$updated = 0

foreach ($file in $xmlFiles) {
    $content = Get-Content $file.FullName -Raw -Encoding UTF8
    $newContent = $content -replace 'io\.github\.aedev\.flow', 'io.github.cineplay.app'
    
    if ($content -ne $newContent) {
        Set-Content -Path $file.FullName -Value $newContent -Encoding UTF8 -NoNewline
        $updated++
    }
}
Write-Host "  XML files updated: $updated" -ForegroundColor Green

# Step 4: Rename directory structure
Write-Host ""
Write-Host "Step 4: Renaming directory structure..." -ForegroundColor Cyan

$sourcePaths = @("app\src\main\java", "app\src\debug\java", "app\src\github\java", "app\src\foss\java", 
                 "app\src\androidTest\java", "app\src\test\java", "app\src\testGithub\java", 
                 "app\src\androidTestGithub\java", "benchmark\src\main\java")

foreach ($srcPath in $sourcePaths) {
    $oldPath = Join-Path $srcPath "io\github\aedev\flow"
    if (Test-Path $oldPath) {
        Write-Host "  Processing: $srcPath" -ForegroundColor Yellow
        
        # Create new directory structure
        $newPath = Join-Path $srcPath "io\github\cineplay\app"
        $newDir = Split-Path $newPath -Parent
        if (-not (Test-Path $newDir)) {
            New-Item -ItemType Directory -Path $newDir -Force | Out-Null
        }
        
        # Move files
        if (Test-Path $newPath) {
            Remove-Item -Path $newPath -Recurse -Force
        }
        Move-Item -Path $oldPath -Destination $newPath -Force
        Write-Host "    Renamed directory structure" -ForegroundColor Green
        
        # Clean up old empty directories
        $aedevPath = Join-Path $srcPath "io\github\aedev"
        if (Test-Path $aedevPath) {
            if ((Get-ChildItem $aedevPath -Recurse | Measure-Object).Count -eq 0) {
                Remove-Item -Path $aedevPath -Recurse -Force
                Write-Host "    Cleaned up empty directories" -ForegroundColor Gray
            }
        }
    }
}

Write-Host ""
Write-Host "Package rename completed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "  1. Run: gradle clean"
Write-Host "  2. Commit: git add ."
Write-Host "  3. Push: git push"
