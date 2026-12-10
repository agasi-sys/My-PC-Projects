# My PC Projects - Windows 11 driver setup helper
# For Ryzen 5 5600X, Gigabyte B550 AORUS PRO (confirm board revision),
# and ASUS GeForce RTX 3060 Ti.
#
# This helper detects the PC and opens official driver/support pages.
# It does not silently flash BIOS or install unverified third-party drivers.

$ErrorActionPreference = "Continue"

Write-Host ""
Write-Host "Windows 11 - PC Driver Setup" -ForegroundColor Cyan
Write-Host "Checking system hardware..." -ForegroundColor Cyan

$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$gpu = Get-CimInstance Win32_VideoController
$board = Get-CimInstance Win32_BaseBoard

Write-Host ""
Write-Host "Windows: $($os.Caption) (Build $($os.BuildNumber))"
Write-Host "CPU: $($cpu.Name)"
Write-Host "Motherboard: $($board.Manufacturer) $($board.Product)"
Write-Host "Board version reported by firmware: $($board.Version)"
Write-Host "Graphics:"
$gpu | ForEach-Object { Write-Host " - $($_.Name)" }

Write-Host ""
Write-Host "Opening official driver pages..." -ForegroundColor Yellow

$pages = @(
    @{ Name = "AMD B550 chipset driver"; Url = "https://www.amd.com/en/support/downloads/drivers.html/chipsets/am4/b550.html" },
    @{ Name = "NVIDIA GeForce RTX 3060 Ti driver"; Url = "https://www.nvidia.com/Download/index.aspx" },
    @{ Name = "Gigabyte B550 AORUS PRO support (select exact board revision)"; Url = "https://www.gigabyte.com/Motherboard/B550-AORUS-PRO-rev-10/support" }
)

foreach ($page in $pages) {
    Write-Host "Opening: $($page.Name)"
    Start-Process $page.Url
}

Write-Host ""
Write-Host "Opening Windows Update. Check for updates, including available driver updates."
Start-Process "ms-settings:windowsupdate"

Write-Host ""
Write-Host "Install in this order:"
Write-Host "1. AMD B550 chipset driver, then restart."
Write-Host "2. NVIDIA Game Ready driver for RTX 3060 Ti, then restart if requested."
Write-Host "3. Gigabyte LAN/audio drivers only if missing or needed."
Write-Host "4. Windows Update optional driver updates, after checking their device/provider."
Write-Host ""
Write-Host "IMPORTANT:"
Write-Host "- Confirm the motherboard revision printed on the board before selecting Gigabyte downloads."
Write-Host "- Do not install BIOS unless you have a specific reason and have checked the exact model/revision."
Write-Host "- Do not install every optional driver blindly; avoid replacing a working driver without a reason."
Write-Host ""
Write-Host "Driver pages opened. Review each page and install the appropriate Windows 11 package manually." -ForegroundColor Green
