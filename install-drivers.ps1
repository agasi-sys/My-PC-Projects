# My PC Projects - Windows 11 driver setup helper
# For Ryzen 5 5600X, Gigabyte B550 AORUS PRO and ASUS GeForce RTX 3060 Ti.
# Opens official driver pages. It does not flash BIOS or install unverified drivers.

$ErrorActionPreference = "Continue"

Write-Host ""
Write-Host "Windows 11 - PC Driver Setup" -ForegroundColor Cyan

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
    Write-Host "Hardware detection was incomplete: $($_.Exception.Message)" -ForegroundColor Yellow
}

$pages = @(
    @{ Name = "AMD B550 chipset driver"; Url = "https://www.amd.com/en/support/downloads/drivers.html/chipsets/am4/b550.html" },
    @{ Name = "NVIDIA GeForce RTX 3060 Ti driver"; Url = "https://www.nvidia.com/Download/index.aspx" },
    @{ Name = "Gigabyte B550 AORUS PRO support"; Url = "https://www.gigabyte.com/Motherboard/B550-AORUS-PRO-rev-10/support" },
    @{ Name = "Windows Update"; Url = "ms-settings:windowsupdate" }
)

Write-Host ""
Write-Host "Opening driver pages in your default browser..." -ForegroundColor Yellow

foreach ($page in $pages) {
    Write-Host "Opening $($page.Name): $($page.Url)"
    try {
        if ($page.Url -like "ms-settings:*") {
            Start-Process -FilePath $page.Url -ErrorAction Stop
        } else {
            Start-Process -FilePath "explorer.exe" -ArgumentList $page.Url -ErrorAction Stop
        }
        Start-Sleep -Milliseconds 700
    } catch {
        Write-Host "Could not open automatically: $($page.Name). Copy this link into your browser: $($page.Url)" -ForegroundColor Yellow
    }
}

Write-Host ""
Write-Host "Install in this order:"
Write-Host "1. AMD B550 chipset driver, then restart."
Write-Host "2. NVIDIA Game Ready driver for RTX 3060 Ti."
Write-Host "3. Gigabyte LAN/audio drivers only if needed; confirm the exact motherboard revision first."
Write-Host "4. Check Windows Update for applicable updates."
Write-Host ""
Write-Host "BIOS updates are intentionally not automated. Confirm the exact board model and revision before downloading BIOS."
Write-Host "If a page did not open, copy its URL printed above into your browser." -ForegroundColor Green
