# My PC Projects - Windows 11 driver setup helper
# Opens official driver pages specifically in Brave Browser.
# For Ryzen 5 5600X, Gigabyte B550 AORUS PRO and ASUS GeForce RTX 3060 Ti.
# Does not flash BIOS or install drivers automatically.

$ErrorActionPreference = "Continue"

Write-Host ""
Write-Host "Windows 11 - PC Driver Setup (Brave Browser)" -ForegroundColor Cyan

# Find Brave in common installation locations.
$braveCandidates = @(
    "$env:ProgramFiles\BraveSoftware\Brave-Browser\Application\brave.exe",
    "$env:ProgramFiles(x86)\BraveSoftware\Brave-Browser\Application\brave.exe",
    "$env:LOCALAPPDATA\BraveSoftware\Brave-Browser\Application\brave.exe"
)
$brave = $braveCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $brave) {
    $cmd = Get-Command brave.exe -ErrorAction SilentlyContinue
    if ($cmd) { $brave = $cmd.Source }
}

if (-not $brave) {
    Write-Host "Brave Browser was not found. Install Brave first or edit the path in this script." -ForegroundColor Red
    exit 1
}

Write-Host "Using Brave: $brave" -ForegroundColor Green

try {
    $os = Get-CimInstance Win32_OperatingSystem
    $cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
    $gpu = Get-CimInstance Win32_VideoController
    $board = Get-CimInstance Win32_BaseBoard
    Write-Host "Windows: $($os.Caption) (Build $($os.BuildNumber))"
    Write-Host "CPU: $($cpu.Name)"
    Write-Host "Motherboard: $($board.Manufacturer) $($board.Product)"
    Write-Host "Board version reported by firmware: $($board.Version)"
    Write-Host "Graphics:"
    $gpu | ForEach-Object { Write-Host " - $($_.Name)" }
} catch {
    Write-Host "Hardware detection incomplete: $($_.Exception.Message)" -ForegroundColor Yellow
}

$urls = @(
    "https://www.amd.com/en/support/downloads/drivers.html/chipsets/am4/b550.html",
    "https://www.nvidia.com/Download/index.aspx",
    "https://www.gigabyte.com/Motherboard/B550-AORUS-PRO-rev-10/support"
)

Write-Host ""
Write-Host "Opening AMD, NVIDIA and Gigabyte driver pages in Brave..." -ForegroundColor Yellow
Start-Process -FilePath $brave -ArgumentList $urls

Write-Host "Opening Windows Update..."
Start-Process -FilePath "ms-settings:windowsupdate"

Write-Host ""
Write-Host "Install order: AMD chipset, restart, NVIDIA graphics, then only needed Gigabyte LAN/audio drivers."
Write-Host "Confirm the exact motherboard revision before selecting Gigabyte downloads. BIOS updates are not automated."
