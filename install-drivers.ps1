# My PC Projects - Windows 11 driver setup helper
# For Ryzen 5 5600X, Gigabyte B550 AORUS PRO and ASUS GeForce RTX 3060 Ti.
# Opens official driver pages; does not flash BIOS or install drivers automatically.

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
    Write-Host "Hardware detection incomplete: $($_.Exception.Message)" -ForegroundColor Yellow
}

# Open web URLs directly through Windows' registered default-browser handler.
$webPages = @(
    @{ Name = "AMD B550 chipset driver"; Url = "https://www.amd.com/en/support/downloads/drivers.html/chipsets/am4/b550.html" },
    @{ Name = "NVIDIA GeForce RTX 3060 Ti driver"; Url = "https://www.nvidia.com/Download/index.aspx" },
    @{ Name = "Gigabyte B550 AORUS PRO support"; Url = "https://www.gigabyte.com/Motherboard/B550-AORUS-PRO-rev-10/support" }
)

foreach ($page in $webPages) {
    Write-Host "Launching $($page.Name)..." -ForegroundColor Yellow
    try {
        Start-Process -FilePath $page.Url -ErrorAction Stop
        Write-Host "Launch requested: $($page.Url)" -ForegroundColor Green
    } catch {
        Write-Host "Could not launch $($page.Name): $($_.Exception.Message)" -ForegroundColor Red
        Write-Host "Open this link manually: $($page.Url)" -ForegroundColor Yellow
    }
    Start-Sleep -Seconds 2
}

Write-Host "Opening Windows Update..."
try {
    Start-Process -FilePath "ms-settings:windowsupdate" -ErrorAction Stop
} catch {
    Write-Host "Open Windows Settings > Windows Update manually." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Install order:"
Write-Host "1. AMD B550 chipset driver, then restart."
Write-Host "2. NVIDIA Game Ready driver for RTX 3060 Ti."
Write-Host "3. Gigabyte LAN/audio drivers only if needed; confirm the exact motherboard revision first."
Write-Host "4. Check Windows Update for applicable updates."
Write-Host "BIOS updates are not automated. Confirm exact motherboard model and revision before any BIOS download."
