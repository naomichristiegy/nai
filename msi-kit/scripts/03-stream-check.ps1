# JUSTUS ROCK stream laptop (MSI): readiness check before going live with Fortnite.
# Run: right-click > Run with PowerShell (no admin needed). Prints PASS / FIX lines.
$ErrorActionPreference = "SilentlyContinue"
function Pass($m) { Write-Host "PASS  $m" -ForegroundColor Green }
function Fix($m)  { Write-Host "FIX   $m" -ForegroundColor Magenta }

Write-Host "=== GPU and driver ==="
$gpu = Get-CimInstance Win32_VideoController | Where-Object Name -match "NVIDIA" | Select-Object -First 1
if ($gpu) {
  Pass "$($gpu.Name), driver $($gpu.DriverVersion) ($($gpu.DriverDate.ToString('yyyy-MM-dd')))"
  if ($gpu.DriverDate -lt (Get-Date).AddDays(-120)) { Fix "Driver older than 4 months. Run scripts\01-nvidia-driver.cmd, then NVIDIA App > Drivers." }
  if (Get-Command nvidia-smi) {
    $enc = & nvidia-smi --query-gpu=encoder.stats.sessionCount --format=csv,noheader
    Pass "NVENC encoder present (active sessions now: $enc). Use NVENC in OBS, not x264."
    if ($gpu.Name -match "RTX 40|RTX 50") { Pass "GPU supports AV1 encoding: use AV1 for YouTube, H.264 for Twitch/TikTok/Kick." }
  }
} else { Fix "No NVIDIA GPU visible. MSI Center > GPU Switch must be Discrete Graphics Mode (reboot), and the laptop must be plugged in." }

Write-Host "`n=== Power ==="
$plan = (powercfg /getactivescheme) -replace '.*\((.*)\).*','$1'
Pass "Active power plan: $plan"
if ((Get-CimInstance Win32_Battery).BatteryStatus -eq 1) { Fix "On battery. Plug in: the GPU throttles hard on battery." }
$mon = (powercfg /query SCHEME_CURRENT SUB_VIDEO VIDEOIDLE | Select-String "Current AC Power Setting Index") -replace '.*0x',''
if ($mon -and [int]"0x$mon" -ne 0) { Fix "Screen still sleeps on AC. Run scripts\00-never-sleep.cmd." } else { Pass "Screen never sleeps on AC." }

Write-Host "`n=== Software ==="
$obs = Get-ChildItem "C:\Program Files\obs-studio\bin\64bit\obs64.exe","${env:ProgramFiles}\obs-studio\bin\64bit\obs64.exe" | Select-Object -First 1
if ($obs) { Pass "OBS Studio $((Get-Item $obs).VersionInfo.ProductVersion) installed." } else { Fix "OBS not found. Run scripts\02-install-streaming.cmd." }
$epic = Get-ChildItem "${env:ProgramFiles(x86)}\Epic Games\Launcher\Portal\Binaries\Win64\EpicGamesLauncher.exe"
if ($epic) { Pass "Epic Games Launcher installed." } else { Fix "Epic Games Launcher not found. Run scripts\02-install-streaming.cmd." }
$fn = Get-ChildItem "C:\Program Files\Epic Games\Fortnite\FortniteGame\Binaries\Win64\FortniteClient-Win64-Shipping.exe","?:\Epic Games\Fortnite\FortniteGame\Binaries\Win64\FortniteClient-Win64-Shipping.exe","?:\Fortnite\FortniteGame\Binaries\Win64\FortniteClient-Win64-Shipping.exe" | Select-Object -First 1
if ($fn) { Pass "Fortnite installed at $($fn.Directory.Parent.Parent.Parent.FullName)" } else { Fix "Fortnite not installed. Epic Games Launcher > Store > Fortnite > Install (Easy Anti-Cheat installs with it)." }
$profile = Join-Path $env:APPDATA "obs-studio\basic\profiles\JustusRock\basic.ini"
if (Test-Path $profile) { Pass "OBS profile 'JustusRock' present." } else { Fix "OBS profile missing. Run Streaming\install-obs-profile.ps1 (needs OBS opened once first)." }

Write-Host "`n=== Network ==="
$ad = Get-NetAdapter | Where-Object Status -eq "Up" | Select-Object -First 1
if ($ad) {
  if ($ad.Name -match "Wi-Fi|Wireless") { Fix "Streaming over Wi-Fi ($($ad.LinkSpeed)). Use an Ethernet cable or USB-C Ethernet adapter for a stable stream." }
  else { Pass "Wired network: $($ad.Name) at $($ad.LinkSpeed)." }
}
$ping = Test-Connection 1.1.1.1 -Count 4 | Measure-Object -Property ResponseTime -Average
if ($ping.Average) { if ($ping.Average -gt 60) { Fix "Ping $([int]$ping.Average) ms. High for live play." } else { Pass "Ping $([int]$ping.Average) ms." } }
Write-Host "Upload speed: run a speed test (fast.com) and set OBS bitrate to ~70% of upload, max per platform in Streaming\STREAM-SETTINGS.md."

Write-Host "`n=== Windows ==="
$gm = Get-ItemProperty "HKCU:\Software\Microsoft\GameBar" -Name AllowAutoGameMode
if ($gm.AllowAutoGameMode -eq 0) { Fix "Game Mode is off. Settings > Gaming > Game Mode > On." } else { Pass "Game Mode on." }
$hags = (Get-ItemProperty "HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" -Name HwSchMode).HwSchMode
if ($hags -eq 2) { Pass "Hardware-accelerated GPU scheduling on." } else { Fix "Turn on Settings > System > Display > Graphics > Hardware-accelerated GPU scheduling (helps NVENC + Fortnite)." }
$fso = Get-Process -Name "FortniteClient-Win64-Shipping"
if ($fso) { Pass "Fortnite is running; OBS Game Capture should hook it." }
Write-Host "`nDone. Fix the magenta lines, then go live with the checklist in Streaming\STREAM-SETTINGS.md."
Read-Host "Press Enter to close"
