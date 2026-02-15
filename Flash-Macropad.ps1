# One script to flash your macropad. Run this, then do what it says.
# You need the .ihx file in this folder (or pass its path).

param([string]$FirmwarePath = "")

$ErrorActionPreference = "Stop"

# Find firmware file
if ($FirmwarePath -and (Test-Path $FirmwarePath)) {
    $ihx = $FirmwarePath
} else {
    $here = Split-Path -Parent $MyInvocation.MyCommand.Path
    $ihx = Get-ChildItem -Path $here -Filter "*.ihx" -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $ihx) {
        $ihx = Join-Path $here "firmware.ihx"
        if (-not (Test-Path $ihx)) {
            Write-Host ""
            Write-Host "No .ihx file found. Put firmware.ihx (or any .ihx) in this folder:" -ForegroundColor Yellow
            Write-Host "  $here"
            Write-Host ""
            Write-Host "Get it from: GitHub Actions -> Build firmware -> Artifacts -> firmware" -ForegroundColor Cyan
            exit 1
        }
    } else {
        $ihx = $ihx.FullName
    }
}

# Check wchisp
$wchisp = Get-Command wchisp -ErrorAction SilentlyContinue
if (-not $wchisp) {
    Write-Host "wchisp not found. It should be in PATH (it was installed earlier)." -ForegroundColor Red
    Write-Host "Try closing and reopening PowerShell, or run from: $env:LOCALAPPDATA\wchisp\wchisp-win-x64" -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "=== Flash macropad ===" -ForegroundColor Green
Write-Host "Firmware: $ihx"
Write-Host ""
Write-Host "Do this now:" -ForegroundColor Cyan
Write-Host "  1. Unplug the macropad from USB."
Write-Host "  2. Put it in BOOTLOADER mode:"
Write-Host "     - If it has a BOOT button: hold BOOT, then plug USB in, then release."
Write-Host "     - If not: short the RST pin to GND, plug USB in, then release the short."
Write-Host "  3. When ready, press ENTER here and the script will flash immediately."
Write-Host ""
Read-Host "Press ENTER after the pad is in bootloader and plugged in"

& wchisp flash $ihx
if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "Done. Unplug and plug the pad back in; it will use the new firmware." -ForegroundColor Green
} else {
    Write-Host ""
    Write-Host "Flash failed. Make sure the pad is in bootloader (you only have a few seconds)." -ForegroundColor Red
    Write-Host "Try again: unplug, enter bootloader, plug in, run this script and press ENTER quickly." -ForegroundColor Yellow
    exit 1
}
