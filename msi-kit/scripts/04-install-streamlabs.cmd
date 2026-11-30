@echo off
rem JUSTUS ROCK stream laptop (MSI): Streamlabs Desktop, for native TikTok LIVE login (no stream key).
rem Run as administrator. OBS stays installed as the fallback.
winget install --id Streamlabs.Streamlabs -e --accept-package-agreements --accept-source-agreements
if errorlevel 1 (
  echo winget could not find or install Streamlabs Desktop. Opening the download page instead.
  start https://streamlabs.com/streamlabs-live-streaming-software
)
echo.
echo NEXT (Streaming\TIKTOK-STREAMLABS.md has the detail):
echo  1. Open Streamlabs Desktop ^> Log in ^> TikTok, with the grown-up's TikTok account (TikTok LIVE is 18+).
echo  2. Settings ^> Stream ^> TikTok ^> "Apply for TikTok LIVE Permission". Fill the form: Gaming, Fortnite, Streamlabs Desktop.
echo  3. Until TikTok approves, paste the Server URL + Stream key from TikTok LIVE Studio once; Streamlabs keeps them.
echo  4. After approval the key fields disappear and Go Live works from the TikTok login alone.
pause
