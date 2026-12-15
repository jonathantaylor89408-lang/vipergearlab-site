# VIPER GEARLABS // STANDALONE WINDOWS DESKTOP INSTALLER
$ErrorActionPreference = "Stop"
$AppDir   = Join-Path $env:LOCALAPPDATA "ViperGearLabs"
$GrokUrl  = "https://vipergearlab.grok.me"
$SiteUrl  = "https://vipergearlab.com/viper-omega.html"
$Desktop  = [Environment]::GetFolderPath("Desktop")

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " VIPER GEARLABS // WINDOWS DESKTOP STANDALONE INSTALLER" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan

New-Item -ItemType Directory -Force -Path $AppDir | Out-Null

# Locate Edge or Chrome for standalone app-window mode
$Browser = @(
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
  "${env:ProgramFiles}\Microsoft\Edge\Application\msedge.exe",
  "${env:ProgramFiles}\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1

$WshShell = New-Object -ComObject WScript.Shell
$Shortcut = $WshShell.CreateShortcut((Join-Path $Desktop "Viper Omega Radar.lnk"))

if ($Browser) {
  $Shortcut.TargetPath = $Browser
  $Shortcut.Arguments  = "--app=$GrokUrl"
} else {
  $Shortcut.TargetPath = $GrokUrl
}
$Shortcut.WorkingDirectory = $AppDir
$Shortcut.Description = "Viper Omega Radar — Standalone Desktop Command Deck"
$Shortcut.Save()

Write-Host "[OK] Desktop launcher created: $Desktop\Viper Omega Radar.lnk" -ForegroundColor Green
Write-Host "     Command Deck: $GrokUrl"
Write-Host "     Storefront:   $SiteUrl"
