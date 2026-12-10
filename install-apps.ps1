# My PC Projects - Selected app installer
# Installs only the apps requested in the PC setup list using WinGet.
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
Write-Host "Razer THX Spatial Audio is not included in this WinGet list; install it from Razer's official support/software page if your audio device supports it."
Read-Host "Press Enter to close"
