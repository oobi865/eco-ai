# Build the eco.ai Windows .exe installer with NSIS.
# Run on Windows after:  npm run build:app
# Result: dist\eco.ai-<version>-setup.exe
# Requires NSIS:  winget install NSIS.NSIS   (provides makensis.exe)
# Park theme: installer\windows\welcome.bmp + header.bmp (same park as DMG).
$ErrorActionPreference = "Stop"
Set-Location (Join-Path $PSScriptRoot "..")

$version = (Get-Content package.json | ConvertFrom-Json).version
$appExe = "src-tauri\target\release\eco-ai.exe"
if (-not (Test-Path $appExe)) {
    throw "eco-ai.exe not found at $appExe. Run 'npm run build:app' first (on Windows)."
}

$makensis = Get-Command makensis -ErrorAction SilentlyContinue
if (-not $makensis) {
    $candidate = "${env:ProgramFiles(x86)}\NSIS\makensis.exe"
    if (Test-Path $candidate) { $makensis = $candidate }
}
if (-not $makensis) {
    throw "makensis not found. Install NSIS: winget install NSIS.NSIS"
}

New-Item -ItemType Directory -Force dist | Out-Null
& $makensis "/DVERSION=$version" "installer\windows\eco-ai.nsi"
if ($LASTEXITCODE -ne 0) { throw "makensis failed with exit code $LASTEXITCODE" }

Write-Host "Built dist\eco.ai-$version-setup.exe"
Write-Host "Unsigned build: code-sign before distributing (see docs/SIGNING.md)."
