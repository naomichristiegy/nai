# Justus Rock stream laptop: session report

## Session 1 (prepared 2026-11-27 in a cloud session, not on the MSI)

**Where this ran:** a claude.ai cloud Linux container. No computer was available over Remote Control,
so nothing below was executed on the MSI. The NVIDIA driver has NOT been updated yet.

**Done (files, ready to run):**
- `scripts/00-never-sleep.cmd`: no sleep, no screen off, lid close ignored on AC.
- `scripts/01-nvidia-driver.cmd`: prints current GPU + driver, installs the NVIDIA App (fallbacks: GeForce Experience, driver page), runs Windows Update driver pass.
- `scripts/02-install-streaming.cmd`: OBS Studio, Epic Games Launcher, MSI Center; installs the Justus Rock OBS profile.
- `scripts/03-stream-check.ps1`: PASS/FIX report on GPU, driver age, NVENC, power, OBS, Fortnite, network, Game Mode, GPU scheduling.
- `Streaming/obs-profile`: 1080p60 NVENC profile, four scenes with pink backgrounds, mic filter chain, Fortnite game capture.
- `Streaming/STREAM-SETTINGS.md`: Fortnite video settings, per-platform NVENC bitrates, multistream options, audio, go-live checklist, safety rules.

**Blocked (needs the MSI online over Remote Control or run by hand):**
- Driver update, every install, Fortnite download, Epic sign-in, OBS stream keys, MSI Center GPU switch.

**Next session (on the MSI):** run README steps 0 to 5, then follow `Streaming/STREAM-SETTINGS.md` section 5.
