# My PC Projects - Windows app installer
# Uses Microsoft's Windows Package Manager (winget).
# Review each app prompt before installation. Drivers and BIOS are intentionally excluded.

$ErrorActionPreference = "Continue"

Write-Host ""
Write-Host "My PC Setup - App Installer" -ForegroundColor Cyan
Write-Host "This script installs selected applications using winget."
Write-Host "It does NOT install motherboard, chipset, GPU, BIOS or firmware updates."
Write-Host ""

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "winget was not found." -ForegroundColor Red
    Write-Host "Install or update 'App Installer' from Microsoft Store, then run this script again."
    Read-Host "Press Enter to exit"
    exit 1
}

$apps = @(
    @{ Name = "7-Zip"; Id = "7zip.7zip" },
    @{ Name = "WinRAR"; Id = "RARLab.WinRAR" },
    @{ Name = "Google Chrome"; Id = "Google.Chrome" },
    @{ Name = "Brave Browser"; Id = "Brave.Brave" },
    @{ Name = "VLC Media Player"; Id = "VideoLAN.VLC" },
    @{ Name = "HWiNFO"; Id = "REALiX.HWiNFO" },
    @{ Name = "CPU-Z"; Id = "CPUID.CPU-Z" },
    @{ Name = "Steam"; Id = "Valve.Steam" },
    @{ Name = "Epic Games Launcher"; Id = "EpicGames.EpicGamesLauncher" },
    @{ Name = "Discord"; Id = "Discord.Discord" },
    @{ Name = "OBS Studio"; Id = "OBSProject.OBSStudio" },
    @{ Name = "OpenRGB"; Id = "CalcProgrammer1.OpenRGB" },
    @{ Name = "Audacity"; Id = "Audacity.Audacity" },
    @{ Name = "Microsoft PowerToys"; Id = "Microsoft.PowerToys" },
    @{ Name = "ShareX"; Id = "ShareX.ShareX" },
    @{ Name = "Tailscale"; Id = "Tailscale.Tailscale" }
)

$installed = 0
$skipped = 0
$failed = 0

foreach ($app in $apps) {
    Write-Host ""
    $answer = Read-Host "Install $($app.Name)? (Y/N)"
    if ($answer -notmatch '^(y|yes)$') {
        $skipped++
        continue
    }

    Write-Host "Installing $($app.Name)..." -ForegroundColor Cyan
    winget install --exact --id $app.Id --source winget --accept-source-agreements --accept-package-agreements
    if ($LASTEXITCODE -eq 0) {
        Write-Host "$($app.Name) installed successfully." -ForegroundColor Green
        $installed++
    } else {
        Write-Host "Install failed or needs attention: $($app.Name) (exit code $LASTEXITCODE)." -ForegroundColor Yellow
        $failed++
    }
}

Write-Host ""
Write-Host "Finished. Installed: $installed | Skipped: $skipped | Needs attention: $failed" -ForegroundColor Cyan
Write-Host "Razer THX: install or configure it through the official Razer support/software page if your headset supports it."
Write-Host "Restart Windows if an installer requests it."
Read-Host "Press Enter to close"
