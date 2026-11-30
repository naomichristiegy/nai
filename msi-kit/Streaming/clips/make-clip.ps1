<#
Cuts one clip from a Justus Rock stream recording and writes a landscape (1920x1080) and a vertical (1080x1920) MP4.
Usage:
  .\make-clip.ps1 -Recording "C:\...\JustusRock 2026-11-30 19-02-11.mkv" -Start 00:42:10 -Length 25 -Name victory-royale
Optional: -Caption "VICTORY ROYALE"  (text at the top of the vertical clip; default JUSTUS ROCK)
          -OutDir  (default %USERPROFILE%\Videos\JustusRock\clips)
          -NoVertical / -NoLandscape to skip one of the two outputs
Needs ffmpeg on PATH (winget install Gyan.FFmpeg).
#>
param(
  [Parameter(Mandatory)][string]$Recording,
  [Parameter(Mandatory)][string]$Start,
  [Parameter(Mandatory)][int]$Length,
  [Parameter(Mandatory)][string]$Name,
  [string]$Caption = "JUSTUS ROCK",
  [string]$OutDir = (Join-Path $env:USERPROFILE "Videos\JustusRock\clips"),
  [switch]$NoVertical,
  [switch]$NoLandscape
)
$ErrorActionPreference = "Stop"
if (-not (Get-Command ffmpeg -ErrorAction SilentlyContinue)) { throw "ffmpeg not found. Run: winget install Gyan.FFmpeg, then open a new PowerShell." }
if (-not (Test-Path $Recording)) { throw "Recording not found: $Recording" }
if ($Length -lt 3 -or $Length -gt 180) { throw "Length must be 3 to 180 seconds." }
if ($Name -notmatch '^[A-Za-z0-9_-]+$') { throw "Name: letters, numbers, - and _ only." }
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
$stamp = Get-Date -Format "yyyy-MM-dd"
$font = "C\:/Windows/Fonts/seguibl.ttf"   # Segoe UI Black, same face as the overlays
$safeCaption = $Caption -replace "[':\\]", ""

# Pick NVENC when an NVIDIA GPU is present, else x264.
$venc = "libx264 -preset medium -crf 18"
if (& ffmpeg -hide_banner -encoders 2>$null | Select-String "h264_nvenc") { $venc = "h264_nvenc -preset p5 -tune hq -rc vbr -cq 19 -b:v 0" }

if (-not $NoLandscape) {
  $out = Join-Path $OutDir "$stamp-$Name-landscape.mp4"
  Write-Host "Landscape -> $out"
  & ffmpeg -hide_banner -loglevel error -y -ss $Start -t $Length -i $Recording `
    -vf "scale=1920:1080:force_original_aspect_ratio=decrease,pad=1920:1080:(ow-iw)/2:(oh-ih)/2,fps=60,format=yuv420p" `
    -c:v $venc.Split(" ") -c:a aac -b:a 192k -movflags +faststart $out
}

if (-not $NoVertical) {
  $out = Join-Path $OutDir "$stamp-$Name-vertical.mp4"
  Write-Host "Vertical  -> $out"
  # Background: the frame blown up to fill 1080x1920 and blurred. Foreground: the frame fitted to 1080 wide, centred.
  # Caption: pink JUSTUS ROCK band at the top, inside the TikTok-safe area.
  $filter = "[0:v]split=2[bg][fg];" +
            "[bg]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=20:8,eq=brightness=-0.15[bgb];" +
            "[fg]scale=1080:-2[fgs];" +
            "[bgb][fgs]overlay=(W-w)/2:(H-h)/2,fps=60,format=yuv420p," +
            "drawtext=fontfile='$font':text='$safeCaption':fontcolor=white:fontsize=84:borderw=6:bordercolor=0xFF2E8B:x=(w-text_w)/2:y=220"
  & ffmpeg -hide_banner -loglevel error -y -ss $Start -t $Length -i $Recording `
    -filter_complex $filter -c:v $venc.Split(" ") -c:a aac -b:a 192k -movflags +faststart $out
}
Write-Host "Done. Watch each clip once before posting (Streaming\CLIPS.md section 4)."
