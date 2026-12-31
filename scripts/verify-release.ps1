#requires -Version 5.1
<#
.SYNOPSIS
    Verify AutoAtlas release downloads against SHA256SUMS.txt and manifest.json.
.EXAMPLE
    powershell -NoProfile -ExecutionPolicy Bypass -File .\scripts\verify-release.ps1 -Release v0.3.0
#>
[CmdletBinding()]
param(
    [string]$Release = 'v0.3.0'
)

$ErrorActionPreference = 'Stop'
$repo = Split-Path -Parent $PSScriptRoot
$releaseDir = Join-Path $repo (Join-Path 'releases' $Release)
if (-not (Test-Path -LiteralPath $releaseDir -PathType Container)) {
    Write-Error "release directory not found: $releaseDir"
    exit 2
}
$sumsPath = Join-Path $releaseDir 'SHA256SUMS.txt'
$manifestPath = Join-Path $releaseDir 'manifest.json'
if (-not (Test-Path -LiteralPath $sumsPath)) { Write-Error "missing $sumsPath"; exit 2 }

$failed = 0
$checked = 0
$lines = Get-Content -LiteralPath $sumsPath
foreach ($line in $lines) {
    if ([string]::IsNullOrWhiteSpace($line)) { continue }
    if ($line -notmatch '^([0-9a-fA-F]{64})\s+(.+)$') {
        Write-Host "BAD LINE: $line" -ForegroundColor Red
        $failed++
        continue
    }
    $expected = $Matches[1].ToLowerInvariant()
    $name = $Matches[2].Trim()
    $file = Join-Path $releaseDir $name
    if (-not (Test-Path -LiteralPath $file -PathType Leaf)) {
        Write-Host "MISSING: $name" -ForegroundColor Red
        $failed++
        continue
    }
    $actual = (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash.ToLowerInvariant()
    $checked++
    if ($actual -eq $expected) {
        Write-Host "OK      $name  ($((Get-Item -LiteralPath $file).Length) bytes)"
    } else {
        Write-Host "MISMATCH $name" -ForegroundColor Red
        Write-Host "  expected $expected"
        Write-Host "  actual   $actual"
        $failed++
    }
}

if (Test-Path -LiteralPath $manifestPath) {
    try {
        $manifest = Get-Content -Raw -LiteralPath $manifestPath | ConvertFrom-Json
        foreach ($a in $manifest.artifacts) {
            $file = Join-Path $releaseDir $a.file
            if (-not (Test-Path -LiteralPath $file -PathType Leaf)) { Write-Host "MISSING (manifest): $($a.file)" -ForegroundColor Red; $failed++; continue }
            $h = (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash.ToLowerInvariant()
            if ($h -ne $a.sha256) { Write-Host "MISMATCH (manifest): $($a.file)" -ForegroundColor Red; $failed++ }
            if ((Get-Item -LiteralPath $file).Length -ne [int64]$a.bytes) { Write-Host "SIZE MISMATCH (manifest): $($a.file)" -ForegroundColor Red; $failed++ }
        }
    } catch {
        Write-Host "INVALID MANIFEST: $($_.Exception.Message)" -ForegroundColor Red
        $failed++
    }
}

if ($failed -gt 0) {
    Write-Host "FAILED: $failed problem(s), $checked download(s) checked" -ForegroundColor Red
    exit 1
}
if ($checked -eq 0) { Write-Host 'FAILED: no checksums found' -ForegroundColor Red; exit 1 }
Write-Host "ALL OK: $checked download(s) match SHA256SUMS.txt (+ manifest)"
exit 0
