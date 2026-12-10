# My PC Projects - Selected app installer
# Installs the selected apps using WinGet after one confirmation.
# Razer THX Spatial Audio is not included because a verified WinGet package ID is unavailable.

$ErrorActionPreference = "Continue"

Write-Host ""
Write-Host "Selected PC Apps - WinGet Installer" -ForegroundColor Cyan

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "winget was not found. Install or update App Installer from Microsoft Store." -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}

$apps = @(
    @{ Name = "Steam"; Id = "Valve.Steam" },
    @{ Name = "Discord"; Id = "Discord.Discord" },
    @{ Name = "Epic Games Launcher"; Id = "EpicGames.EpicGamesLauncher" },
    @{ Name = "Brave Browser"; Id = "Brave.Brave" },
    @{ Name = "OBS Studio"; Id = "OBSProject.OBSStudio" },
    @{ Name = "OpenRGB"; Id = "CalcProgrammer1.OpenRGB" },
    @{ Name = "WinRAR"; Id = "RARLab.WinRAR" }
)

Write-Host "The following apps will be installed:" -ForegroundColor Yellow
$apps | ForEach-Object { Write-Host " - $($_.Name)" }

$confirmation = Read-Host "Continue with all 7 installations? (Y/N)"
if ($confirmation -notmatch '^(y|yes)$') {
    Write-Host "Installation cancelled."
    Read-Host "Press Enter to close"
    exit 0
}

$installed = 0
$failed = 0

foreach ($app in $apps) {
    Write-Host ""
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
Write-Host "Finished. Installed: $installed | Needs attention: $failed" -ForegroundColor Cyan
Write-Host "Razer THX Spatial Audio is not included; install it from Razer's official support/software page if your audio device supports it."
Read-Host "Press Enter to close"
