# Takes a full-screen screenshot into Pictures\JustusRock\screenshots\ (for the TikTok LIVE application,
# clips, or asking for help). Run it while the Live - Fortnite scene is on screen in Streamlabs.
# Check the picture before sending it anywhere: no stream key, no email, no full names visible.
Add-Type -AssemblyName System.Windows.Forms, System.Drawing
$dir = Join-Path ([Environment]::GetFolderPath("MyPictures")) "JustusRock\screenshots"
New-Item -ItemType Directory -Force -Path $dir | Out-Null
$b = [System.Windows.Forms.SystemInformation]::VirtualScreen
$bmp = New-Object System.Drawing.Bitmap $b.Width, $b.Height
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.CopyFromScreen($b.Left, $b.Top, 0, 0, $bmp.Size)
$file = Join-Path $dir ("shot-{0:yyyyMMdd-HHmmss}.png" -f (Get-Date))
$bmp.Save($file, [System.Drawing.Imaging.ImageFormat]::Png)
$g.Dispose(); $bmp.Dispose()
Write-Host "Saved $file" -ForegroundColor Green
Start-Process $dir
