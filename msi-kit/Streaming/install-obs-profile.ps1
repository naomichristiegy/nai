# Copies the Justus Rock OBS profile and scene collection into the user's OBS config.
# Safe to run again; existing copies are overwritten. Stream keys are NOT included: paste them in OBS.
$ErrorActionPreference = "Stop"
$Src  = Join-Path $PSScriptRoot "obs-profile"
$Base = Join-Path $env:APPDATA "obs-studio\basic"
if (-not (Test-Path (Join-Path $env:APPDATA "obs-studio"))) {
  Write-Host "OBS has not been opened yet on this account. Open OBS once (skip the wizard), close it, run this again."
  exit 1
}
New-Item -ItemType Directory -Force -Path (Join-Path $Base "profiles\JustusRock") | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $Base "scenes") | Out-Null
Copy-Item -Force (Join-Path $Src "basic.ini")        (Join-Path $Base "profiles\JustusRock\basic.ini")
Copy-Item -Force (Join-Path $Src "JustusRock.json")  (Join-Path $Base "scenes\JustusRock.json")
Write-Host "Installed. In OBS: Profile > JustusRock, Scene Collection > JustusRock."
Write-Host "Then Settings > Stream > Service > pick the platform and paste the stream key."
