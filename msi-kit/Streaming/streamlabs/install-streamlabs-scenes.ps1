# Installs the Shaggy & Justus Rock scene kit for Streamlabs Desktop.
#  1. Copies the overlays, pet photos and stinger to %LOCALAPPDATA%\JustusRock\streamlabs (a fixed path the scenes point at).
#  2. Writes the scene collection into the OBS scenes folder so Streamlabs' "Import from OBS" can pick it up.
# Stream keys are NOT included anywhere. Safe to run again; existing copies are overwritten.
$ErrorActionPreference = "Stop"
$Src  = $PSScriptRoot
$Dest = Join-Path $env:LOCALAPPDATA "JustusRock\streamlabs"

New-Item -ItemType Directory -Force -Path $Dest | Out-Null
Copy-Item -Recurse -Force (Join-Path $Src "overlays") $Dest
Copy-Item -Recurse -Force (Join-Path $Src "stinger")  $Dest
Write-Host "Overlays installed to $Dest" -ForegroundColor Green

# Scene collection with the real path filled in (OBS wants forward slashes).
$fwd  = $Dest -replace '\\', '/'
$json = (Get-Content (Join-Path $Src "ShaggyJustusRock.json") -Raw) -replace '__OVERLAYS__', $fwd
$obsScenes = Join-Path $env:APPDATA "obs-studio\basic\scenes"
New-Item -ItemType Directory -Force -Path $obsScenes | Out-Null
Set-Content -Path (Join-Path $obsScenes "ShaggyJustusRock.json") -Value $json -Encoding UTF8
Write-Host "Scene collection written to $obsScenes\ShaggyJustusRock.json" -ForegroundColor Green

if (-not (Test-Path (Join-Path $Dest "stinger\stinger.webm"))) {
  Write-Host "No stinger.webm yet. Run stinger\make-stinger.ps1 after adding the pet photos." -ForegroundColor Magenta
}

Write-Host ""
Write-Host "NEXT, in Streamlabs Desktop:"
Write-Host "  Settings > Scene Collections > Import from OBS  (imports ShaggyJustusRock)"
Write-Host "  or add each page by hand: + Source > Browser Source > Local file > $Dest\overlays\<main|brb|end|live>.html, 1920x1080"
Write-Host "  Scene Transitions > + > Stinger > $Dest\stinger\stinger.webm, Transition Point 750 ms"
Write-Host "  Pet photos live in $Dest\overlays\pets (edit pets.js there, or in this folder and run this script again)."
