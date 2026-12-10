# My PC Projects - Selected app installer
# Installs the selected apps automatically using WinGet.
# No Y/N prompts. Razer THX Spatial Audio is not included (no verified WinGet package ID).

$ErrorActionPreference = "Continue"

Write-Host ""
Write-Host "Selected PC Apps - Automatic WinGet Installer" -ForegroundColor Cyan

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "winget was not found. Install or update App Installer from Microsoft Store." -ForegroundColor Red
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
$failed = 0

foreach ($app in $apps) {
    Write-Host ""
    Write-Host "Installing $($app.Name)..." -ForegroundColor Cyan
    winget install --exact --id $app.Id --source winget --silent --disable-interactivity --accept-source-agreements --accept-package-agreements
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
Write-Host "Note: Some vendor installers may still display their own UI even when WinGet is run silently."
Write-Host "Razer THX Spatial Audio is not included; install it separately from Razer's official support/software page if your device supports it."
