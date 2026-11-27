@echo off
rem JUSTUS ROCK stream laptop (MSI): keep the laptop and its screen awake while streaming.
rem No admin needed. Applies to the active power plan, plugged in and on battery.
powercfg /change monitor-timeout-ac 0
powercfg /change monitor-timeout-dc 0
powercfg /change standby-timeout-ac 0
powercfg /change standby-timeout-dc 0
powercfg /change hibernate-timeout-ac 0
powercfg /change hibernate-timeout-dc 0
powercfg /change disk-timeout-ac 0
powercfg /change disk-timeout-dc 0
rem Lid close does nothing while plugged in (so an external monitor keeps the stream alive)
powercfg /setacvalueindex SCHEME_CURRENT 4f971e89-eebd-4455-a8de-9e59040e7347 5ca83367-6e45-459f-a27b-476b1d01c936 0
powercfg /setactive SCHEME_CURRENT
echo.
echo Screen and laptop sleep are now OFF on the active power plan. Lid close does nothing on AC.
echo Also turn off "Lock screen after" in Settings ^> Accounts ^> Sign-in options if Remote Control gets interrupted.
pause
