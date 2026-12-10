# My PC Projects - Selected app installer
# Copy and paste this whole script into PowerShell, or save it as install-apps.ps1.
# Installs the selected apps using WinGet with no Y/N confirmation prompts.
# Razer THX Spatial Audio is not included because a verified WinGet package ID is unavailable.

$ErrorActionPreference = "Continue"

$apps = @(
    "Valve.Steam",
    "Discord.Discord",
    "EpicGames.EpicGamesLauncher",
    "Brave.Brave",
    "OBSProject.OBSStudio",
    "CalcProgrammer1.OpenRGB",
    "RARLab.WinRAR",
    "Guru3D.RTSS"
)

if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "winget was not found. Install or update App Installer from Microsoft Store." -ForegroundColor Red
    return
}

foreach ($app in $apps) {
    Write-Host "Installing $app ..." -ForegroundColor Cyan
    winget install --id $app --exact --source winget --silent --disable-interactivity --accept-source-agreements --accept-package-agreements
    if ($LASTEXITCODE -eq 0) {
        Write-Host "$app installed successfully." -ForegroundColor Green
    } else {
        Write-Host "$app failed or needs attention. WinGet exit code: $LASTEXITCODE" -ForegroundColor Yellow
    }
}

Write-Host "All selected app installation commands have finished." -ForegroundColor Cyan
Write-Host "Razer THX Spatial Audio is not included; install it separately from Razer's official support/software page if your device supports it."
