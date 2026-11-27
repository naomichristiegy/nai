@echo off
rem JUSTUS ROCK stream laptop (MSI): update the NVIDIA GeForce driver. Run as administrator.
rem Installs the NVIDIA App (replacement for GeForce Experience), which then offers the
rem newest Game Ready driver with one click. Falls back to GeForce Experience, then to the
rem driver download page, if the NVIDIA App is not in winget on this machine.
setlocal
echo === Current NVIDIA GPU and driver ===
where nvidia-smi >nul 2>&1 && nvidia-smi --query-gpu=name,driver_version --format=csv,noheader
if errorlevel 1 (
  for /f "skip=1 tokens=*" %%a in ('wmic path win32_VideoController get Name^,DriverVersion /format:list ^| findstr /i "NVIDIA DriverVersion"') do echo %%a
)
echo.
echo === Installing / upgrading the NVIDIA App ===
winget install --id Nvidia.NVIDIAApp -e --accept-package-agreements --accept-source-agreements
if errorlevel 1 (
  echo NVIDIA App not available via winget here. Trying GeForce Experience...
  winget install --id Nvidia.GeForceExperience -e --accept-package-agreements --accept-source-agreements
)
if errorlevel 1 (
  echo Neither package installed. Opening the NVIDIA driver download page instead.
  start https://www.nvidia.com/en-us/drivers/
)
echo.
echo === Windows Update driver pass (chipset, audio, Wi-Fi) ===
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "try { Install-PackageProvider NuGet -Force -Scope CurrentUser | Out-Null; Install-Module PSWindowsUpdate -Force -Scope CurrentUser; Import-Module PSWindowsUpdate; Get-WindowsUpdate -MicrosoftUpdate -Category Drivers -AcceptAll -Install -IgnoreReboot | Out-String | Write-Host } catch { Write-Host 'PSWindowsUpdate failed: ' $_ ; Write-Host 'Open Settings > Windows Update > Advanced options > Optional updates > Driver updates by hand.' }"
echo.
echo NEXT: open the NVIDIA App ^> Drivers ^> pick "Game Ready Driver" ^> Download ^> Express installation.
echo Reboot when it asks. Then run 03-stream-check.ps1 to confirm the new version.
pause
