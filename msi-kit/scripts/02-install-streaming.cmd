@echo off
rem JUSTUS ROCK stream laptop (MSI): OBS Studio, Epic Games Launcher (for Fortnite), MSI Center.
rem Run as administrator.
winget install --id OBSProject.OBSStudio -e --accept-package-agreements --accept-source-agreements
winget install --id Streamlabs.Streamlabs -e --accept-package-agreements --accept-source-agreements
rem ffmpeg: pet stinger build and stream clips (Streaming\clips\make-clip.ps1).
winget install --id Gyan.FFmpeg -e --accept-package-agreements --accept-source-agreements
winget install --id EpicGames.EpicGamesLauncher -e --accept-package-agreements --accept-source-agreements
rem MSI Center: laptop fan curves, MUX switch (discrete GPU only), battery, MSI driver updates. Microsoft Store id.
winget install --id 9NVMNJCR03XV --source msstore --accept-package-agreements --accept-source-agreements
echo.
echo === Copying the Justus Rock OBS profile and scene collection ===
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Streaming\install-obs-profile.ps1"
echo.
echo === Installing the Shaggy ^& Justus Rock Streamlabs scenes ===
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0..\Streaming\streamlabs\install-streamlabs-scenes.ps1"
echo.
echo NEXT:
echo  1. Epic Games Launcher: sign in (country: United States), Store ^> Fortnite ^> Install. Keep it on the fastest SSD.
echo  2. MSI Center: User Scenario = Extreme Performance; GPU Switch / MUX = Discrete Graphics Mode (reboot).
echo  3. OBS: Settings ^> Stream ^> paste the stream key for each Justus Rock channel. Keys never go in this repo.
echo  4. Run 03-stream-check.ps1 and fix anything it flags.
echo  5. Streamlabs: Settings ^> Scene Collections ^> Import from OBS ^> ShaggyJustusRock. See Streaming\streamlabs\README-STREAMLABS.md.
pause
