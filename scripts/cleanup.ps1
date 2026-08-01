#!/usr/bin/env pwsh
# ============================================================
# Antigravity QA Kit — Workspace Cleanup Utility
# File: scripts/cleanup.ps1
# Usage: .\scripts\cleanup.ps1 [-Mode <safe|deep|dry>] [-Verbose]
# ============================================================
# MODES:
#   safe (default) — Removes temp/cache files, keeps all reports
#   deep           — Also removes all test-output except the latest report
#   dry            — Preview only, no files deleted
# ============================================================

param(
    [ValidateSet("safe","deep","dry")]
    [string]$Mode = "safe",
    [switch]$Verbose
)

$ErrorActionPreference = "Stop"
$WorkspaceRoot = Split-Path -Parent $PSScriptRoot

# ===== COLORS =====
function Write-Header { param($msg) Write-Host "`n  $msg" -ForegroundColor Cyan }
function Write-Ok     { param($msg) Write-Host "  [OK]  $msg" -ForegroundColor Green }
function Write-Skip   { param($msg) Write-Host "  [-]   $msg" -ForegroundColor DarkGray }
function Write-Warn   { param($msg) Write-Host "  [!]   $msg" -ForegroundColor Yellow }
function Write-Dry    { param($msg) Write-Host "  [DRY] $msg" -ForegroundColor Magenta }

$deletedCount = 0
$deletedBytes = 0
$skippedCount = 0

function Remove-SafeItem {
    param([string]$Path, [string]$Reason)
    if (!(Test-Path $Path)) { return }
    $item = Get-Item $Path
    $size = if ($item.PSIsContainer) {
        (Get-ChildItem $Path -Recurse -File | Measure-Object Length -Sum).Sum
    } else { $item.Length }

    if ($Mode -eq "dry") {
        Write-Dry "Would delete: $Path  ($([math]::Round($size/1KB, 1)) KB) - $Reason"
        return
    }

    try {
        Remove-Item $Path -Recurse -Force
        $script:deletedCount++
        $script:deletedBytes += $size
        if ($Verbose) { Write-Ok "Deleted: $Path  ($([math]::Round($size/1KB, 1)) KB)" }
    } catch {
        Write-Warn "Could not delete: $Path - $_"
    }
}

# ===== BANNER =====
Write-Host ""
Write-Host "  +----------------------------------------------------------+" -ForegroundColor Blue
Write-Host "  |        Antigravity QA Kit - Workspace Cleanup            |" -ForegroundColor Blue
Write-Host "  |  Mode: $('{0,-50}' -f $Mode)|" -ForegroundColor Blue
Write-Host "  +----------------------------------------------------------+" -ForegroundColor Blue

if ($Mode -eq "dry") {
    Write-Host "`n  [DRY RUN] No files will actually be deleted.`n" -ForegroundColor Magenta
}

# ============================================================
# SECTION 1: General temp & cache files in workspace
# ============================================================
Write-Header "1/5 - Temp & cache files in workspace root"

$tempPatterns = @(
    "*.tmp", "*.temp", "*.cache", "*.bak", "*.swp",
    "*.DS_Store", "Thumbs.db", "desktop.ini",
    "*~", "*.orig", "*.rej"
)

foreach ($pattern in $tempPatterns) {
    $found = Get-ChildItem -Path $WorkspaceRoot -Filter $pattern -Recurse -File -ErrorAction SilentlyContinue `
             | Where-Object { $_.FullName -notmatch "\\\.git\\" }
    foreach ($f in $found) {
        Remove-SafeItem $f.FullName "General temp file ($pattern)"
    }
}

if ($deletedCount -eq 0 -and $Mode -ne "dry") { Write-Skip "No temp/cache files found." }

# ============================================================
# SECTION 2: Empty directories (excluding .git, .agents, src)
# ============================================================
Write-Header "2/5 - Empty directories (excluding protected paths)"

$emptyDirs = Get-ChildItem -Path $WorkspaceRoot -Directory -Recurse -ErrorAction SilentlyContinue `
    | Where-Object {
        $_.FullName -notmatch "\\(\.git|\.github|\.agents|node_modules|src)\\" -and
        $_.Name -notin @(".git", ".github", ".agents", "node_modules", "src") -and
        (Get-ChildItem $_.FullName -Recurse -File).Count -eq 0
    } | Sort-Object FullName -Descending

foreach ($dir in $emptyDirs) {
    Remove-SafeItem $dir.FullName "Empty directory"
}
if ($emptyDirs.Count -eq 0) { Write-Skip "No empty directories found." }

# ============================================================
# SECTION 3: Java/Maven build artifacts
# ============================================================
Write-Header "3/5 - Java / Maven build artifacts"

$javaArtifacts = @(
    (Join-Path $WorkspaceRoot "target"),
    (Join-Path $WorkspaceRoot ".mvn\wrapper\maven-wrapper.jar"),
    (Join-Path $WorkspaceRoot "*.class")
)

$targetDir = Join-Path $WorkspaceRoot "target"
if (Test-Path $targetDir) {
    Remove-SafeItem $targetDir "Maven target/ build output directory"
} else {
    Write-Skip "No Maven target/ directory found."
}

# .class files scattered outside target/
$classFiles = Get-ChildItem -Path (Join-Path $WorkspaceRoot "src") -Filter "*.class" -Recurse -File -ErrorAction SilentlyContinue
foreach ($f in $classFiles) { Remove-SafeItem $f.FullName "Compiled .class file" }

# ============================================================
# SECTION 4: Old/duplicate test output files
# ============================================================
Write-Header "4/5 - Test output cleanup"

$testOutputDir = Join-Path $WorkspaceRoot "test-output"
if (Test-Path $testOutputDir) {
    # Find all files
    $allReports = Get-ChildItem -Path $testOutputDir -File -Recurse -ErrorAction SilentlyContinue

    if ($Mode -eq "deep") {
        # DEEP: keep only the newest HTML report per story, remove the rest
        $htmlReports = $allReports | Where-Object { $_.Extension -eq ".html" } | Sort-Object LastWriteTime -Descending
        if ($htmlReports.Count -gt 1) {
            $latestPerStory = $htmlReports | Group-Object { $_.Name -replace "_v\d+|_\d{8}|_\d+", "" } `
                              | ForEach-Object { $_.Group | Select-Object -First 1 }
            $toDelete = $htmlReports | Where-Object { $_.FullName -notin ($latestPerStory | Select-Object -ExpandProperty FullName) }
            foreach ($f in $toDelete) { Remove-SafeItem $f.FullName "Older test report (deep mode)" }
        } else {
            Write-Skip "Only 1 HTML report found - keeping it."
        }

        # Remove non-HTML artifacts in test-output (temp screenshots, etc.)
        $nonHtml = $allReports | Where-Object { $_.Extension -notin @(".html", ".md", ".pdf") }
        foreach ($f in $nonHtml) { Remove-SafeItem $f.FullName "Non-report file in test-output (deep mode)" }

    } else {
        # SAFE: only remove obvious temp files within test-output
        $tempInOutput = $allReports | Where-Object { $_.Extension -in @(".tmp", ".temp", ".bak", ".log") }
        foreach ($f in $tempInOutput) { Remove-SafeItem $f.FullName "Temp file in test-output" }
        if ($tempInOutput.Count -eq 0) { Write-Skip "No temp files found in test-output/." }
    }
} else {
    Write-Skip "test-output/ directory does not exist."
}

# ============================================================
# SECTION 5: Antigravity IDE brain temp media storage
# ============================================================
Write-Header "5/5 - Antigravity IDE brain temp media storage"

$brainBase = "$env:LOCALAPPDATA\..\..\Users\$env:USERNAME\.gemini\antigravity-ide\brain"
$brainBase = [System.IO.Path]::GetFullPath($brainBase)
$tempMediaPattern = "$brainBase\*\.tempmediaStorage"

try {
    $tempMediaDirs = Get-ChildItem -Path $brainBase -Filter ".tempmediaStorage" -Directory -Recurse -ErrorAction SilentlyContinue
    if ($tempMediaDirs) {
        foreach ($dir in $tempMediaDirs) {
            $files = Get-ChildItem $dir.FullName -File
            $count = $files.Count
            if ($count -gt 0) {
                # Keep files < 3 days old, remove older ones
                $cutoff = (Get-Date).AddDays(-3)
                $oldFiles = $files | Where-Object { $_.LastWriteTime -lt $cutoff }
                foreach ($f in $oldFiles) {
                    Remove-SafeItem $f.FullName "Old brain temp media (>3 days)"
                }
                if ($oldFiles.Count -eq 0) { Write-Skip "All brain temp media files are recent (<3 days) - keeping." }
            } else { Write-Skip ".tempmediaStorage is already empty." }
        }
    } else {
        Write-Skip "No .tempmediaStorage directories found in brain."
    }

    # Remove old browser scratchpad files (older than 7 days)
    $browserDirs = Get-ChildItem -Path $brainBase -Filter "browser" -Directory -Recurse -ErrorAction SilentlyContinue
    foreach ($bdir in $browserDirs) {
        $oldScratch = Get-ChildItem $bdir.FullName -File -ErrorAction SilentlyContinue `
                      | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-7) }
        foreach ($f in $oldScratch) { Remove-SafeItem $f.FullName "Old browser scratchpad (>7 days)" }
        if (-not $oldScratch) { Write-Skip "Browser scratchpad files are recent - keeping." }
    }
} catch {
    Write-Warn "Could not access brain directory: $_"
}

# ============================================================
# SUMMARY
# ============================================================
Write-Host ""
Write-Host "  -----------------------------------------------------------" -ForegroundColor Blue
Write-Host "   Cleanup Summary" -ForegroundColor White

if ($Mode -eq "dry") {
    Write-Host "   Mode: DRY RUN - no files were deleted." -ForegroundColor Magenta
} else {
    $sizeDisplay = if ($deletedBytes -ge 1MB) {
        "$([math]::Round($deletedBytes/1MB, 2)) MB"
    } elseif ($deletedBytes -ge 1KB) {
        "$([math]::Round($deletedBytes/1KB, 1)) KB"
    } else { "$deletedBytes B" }

    if ($deletedCount -gt 0) {
        Write-Host "   [OK] Deleted : $deletedCount file(s)/folder(s)" -ForegroundColor Green
        Write-Host "   [OK] Freed   : $sizeDisplay" -ForegroundColor Green
    } else {
        Write-Host "   [OK] Workspace already clean - nothing to delete." -ForegroundColor Green
    }
}
Write-Host "  -----------------------------------------------------------" -ForegroundColor Blue
Write-Host ""
