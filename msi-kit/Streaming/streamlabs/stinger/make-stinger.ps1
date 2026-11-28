# Builds stinger.webm: a pink wipe with the pets popping in, used as the Streamlabs scene transition.
# Needs ffmpeg (winget install Gyan.FFmpeg, then reopen the terminal). Run again whenever the pet photos change.
# Right-click > Run with PowerShell. Reads up to three photos listed in ..\overlays\pets\pets.js.
$ErrorActionPreference = "Stop"
$here = $PSScriptRoot
$pets = Join-Path $here "..\overlays\pets"
$out  = Join-Path $here "stinger.webm"

if (-not (Get-Command ffmpeg -ErrorAction SilentlyContinue)) {
  Write-Host "ffmpeg not found. Install it:  winget install --id Gyan.FFmpeg -e   then close and reopen this window." -ForegroundColor Magenta
  exit 1
}
# Pull the file names out of pets.js in order (file: "xxx").
$files = Select-String -Path (Join-Path $pets "pets.js") -Pattern 'file:\s*"([^"]+)"' -AllMatches |
  ForEach-Object { $_.Matches } | ForEach-Object { Join-Path $pets $_.Groups[1].Value } |
  Where-Object { Test-Path $_ } | Select-Object -First 3
if ($files.Count -eq 0) { Write-Host "No pet photos found in $pets. Add them and list them in pets.js." -ForegroundColor Magenta; exit 1 }
while ($files.Count -lt 3) { $files += $files[0] }   # repeat a photo if fewer than three

# 1.5 s at 60 fps, 1920x1080 with alpha. Pink panel wipes in 0-0.5 s, pets pop at 0.45-0.6 s,
# everything wipes out 1.0-1.5 s. Set the transition point in Streamlabs to 750 ms (fully covered).
$filter = @"
color=c=black@0.0:s=1920x1080:r=60:d=1.5,format=yuva420p[base];
color=c=0xfe42ce:s=1920x1080:r=60:d=1.5,format=yuva420p[pink];
[1:v]scale=360:360:force_original_aspect_ratio=increase,crop=360:360,pad=400:400:20:20:color=white,format=rgba,geq=r='if(lt(hypot(X-200,Y-200),172),r(X,Y),255)':g='if(lt(hypot(X-200,Y-200),172),g(X,Y),255)':b='if(lt(hypot(X-200,Y-200),172),b(X,Y),255)':a='if(lt(hypot(X-200,Y-200),192),255,0)'[p1];
[2:v]scale=360:360:force_original_aspect_ratio=increase,crop=360:360,pad=400:400:20:20:color=white,format=rgba,geq=r='if(lt(hypot(X-200,Y-200),172),r(X,Y),255)':g='if(lt(hypot(X-200,Y-200),172),g(X,Y),255)':b='if(lt(hypot(X-200,Y-200),172),b(X,Y),255)':a='if(lt(hypot(X-200,Y-200),192),255,0)'[p2];
[3:v]scale=360:360:force_original_aspect_ratio=increase,crop=360:360,pad=400:400:20:20:color=white,format=rgba,geq=r='if(lt(hypot(X-200,Y-200),172),r(X,Y),255)':g='if(lt(hypot(X-200,Y-200),172),g(X,Y),255)':b='if(lt(hypot(X-200,Y-200),172),b(X,Y),255)':a='if(lt(hypot(X-200,Y-200),192),255,0)'[p3];
[base][pink]overlay=x='if(lt(t,0.5),-1920+1920*(t/0.5)^0.6,if(lt(t,1.0),0,1920*((t-1.0)/0.5)^1.6))':y=0:format=auto[w];
[w][p1]overlay=x=320:y='if(lt(t,0.45),1200,if(lt(t,0.6),340+860*(1-((t-0.45)/0.15))^2,340))':enable='between(t,0.45,1.0)':format=auto[w1];
[w1][p2]overlay=x=760:y='if(lt(t,0.50),1200,if(lt(t,0.65),340+860*(1-((t-0.50)/0.15))^2,340))':enable='between(t,0.50,1.0)':format=auto[w2];
[w2][p3]overlay=x=1200:y='if(lt(t,0.55),1200,if(lt(t,0.70),340+860*(1-((t-0.55)/0.15))^2,340))':enable='between(t,0.55,1.0)':format=auto[v]
"@ -replace "`r?`n", ""

Write-Host "Building $out from:`n  $($files -join "`n  ")"
& ffmpeg -y -hide_banner -loglevel error `
  -f lavfi -i "nullsrc=s=16x16:d=0.1" `
  -loop 1 -framerate 60 -t 1.5 -i $files[0] `
  -loop 1 -framerate 60 -t 1.5 -i $files[1] `
  -loop 1 -framerate 60 -t 1.5 -i $files[2] `
  -filter_complex $filter -map "[v]" `
  -c:v libvpx-vp9 -pix_fmt yuva420p -auto-alt-ref 0 -b:v 0 -crf 24 -row-mt 1 -t 1.5 $out
if ($LASTEXITCODE -ne 0) { Write-Host "ffmpeg failed." -ForegroundColor Magenta; exit 1 }
Write-Host "Done. In Streamlabs: Scene Transitions > + > Stinger > Video File = $out, Transition Point = 750 ms." -ForegroundColor Green
