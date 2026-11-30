# Justus Rock stream kit for the MSI laptop

Gets the MSI (Windows 11, NVIDIA RTX laptop GPU) from "fresh" to "streaming Fortnite on the
Justus Rock socials". Prepared in a cloud session that could not reach the laptop, so nothing
here has been run yet. Run the numbered steps in order; each one is a double-click.

## Order of operations

| Step | What | How |
|------|------|-----|
| 0 | Laptop and screen never sleep, lid close ignored on AC | `scripts\00-never-sleep.cmd` (double-click, no admin) |
| 1 | Let Claude drive the laptop from your phone | Claude Desktop app > Settings > Claude Code > Remote Control > add the folder; or `claude remote-control` in a terminal in the folder |
| 2 | **Update the NVIDIA driver** (NVIDIA App + Game Ready driver) and Windows driver updates | `scripts\01-nvidia-driver.cmd` (right-click, Run as administrator), then NVIDIA App > Drivers > Download > Express. Reboot. |
| 3 | OBS Studio, Streamlabs Desktop, Epic Games Launcher, MSI Center, Justus Rock OBS profile, Shaggy & Justus Rock Streamlabs scenes | `scripts\02-install-streaming.cmd` (right-click, Run as administrator) |
| 4 | Fortnite | Epic Games Launcher > sign in (country: United States) > Store > Fortnite > Install |
| 5 | Readiness check (GPU, driver age, power, network, Game Mode, OBS, Fortnite) | `scripts\03-stream-check.ps1` (right-click, Run with PowerShell) |
| 6 | Encoder, bitrate, audio, multistream, go-live checklist | `Streaming\STREAM-SETTINGS.md` |
| 7 | Streamlabs scenes (Main, Live, BRB, Ending), pet photos, pet stinger, TikTok LIVE application | `Streaming\streamlabs\README-STREAMLABS.md` |
| 8 | TikTok LIVE from Streamlabs by TikTok login, no stream key | `scripts\04-install-streamlabs.cmd` (Run as administrator), then `Streaming\TIKTOK-STREAMLABS.md` |
| 9 | Clips from the recording for TikTok, Shorts, Reels, YouTube | `Streaming\CLIPS.md`, `Streaming\clips\make-clip.ps1` |

## What the NVIDIA step does

The current driver and GPU are printed first. The script installs the **NVIDIA App** through winget
(it replaced GeForce Experience in 2024), falling back to GeForce Experience, then to the driver download
page if neither package is available. Open the NVIDIA App, Drivers tab, pick **Game Ready Driver**
(not Studio), Download, Express installation, reboot. The script also pulls Windows Update driver
updates (chipset, audio, Wi-Fi) through PowerShell.

MSI-specific drivers and BIOS come from **MSI Center** (installed in step 3). Also set there:
User Scenario = Extreme Performance, and GPU Switch = **Discrete Graphics Mode** so Fortnite and
NVENC both run on the RTX, not the Intel/AMD iGPU. That switch needs a reboot.

## Layout

```
msi-kit/
  scripts/00-never-sleep.cmd         power settings
  scripts/01-nvidia-driver.cmd       NVIDIA App + driver, Windows driver updates
  scripts/02-install-streaming.cmd   OBS, Epic Games Launcher, MSI Center, OBS profile
  scripts/03-stream-check.ps1        PASS/FIX readiness report
  scripts/04-install-streamlabs.cmd  Streamlabs Desktop (native TikTok LIVE login)
  Streaming/install-obs-profile.ps1  copies the profile + scenes into %APPDATA%\obs-studio
  Streaming/obs-profile/basic.ini    OBS profile: 1080p60, NVENC, advanced output, local recording
  Streaming/obs-profile/JustusRock.json  scenes: Starting Soon, Live - Fortnite, Be Right Back, Ending
  Streaming/STREAM-SETTINGS.md       Fortnite + OBS settings per platform, audio, checklist, safety
  Streaming/TIKTOK-STREAMLABS.md     TikTok LIVE permission through Streamlabs, apply steps, key fallback
  Streaming/CLIPS.md                 recording, replay buffer, Highlighter, posting checklist
  Streaming/clips/make-clip.ps1      cuts a clip into landscape + vertical MP4s with ffmpeg
  Streaming/streamlabs/              Streamlabs Desktop kit for "Shaggy & Justus Rock"
    README-STREAMLABS.md             install, scene setup, TikTok LIVE application, safety
    ShaggyJustusRock.json            scene collection (Main, Live - Fortnite, Be Right Back, Ending, Pets Stinger)
    install-streamlabs-scenes.ps1    copies overlays to %LOCALAPPDATA%\JustusRock and registers the collection
    overlays/*.html                  pink pages with the pets; overlays/pets/ holds the photos + pets.js
    stinger/make-stinger.ps1         builds stinger.webm (pink wipe, pets pop in) with ffmpeg
    screenshot.ps1                   full-screen screenshot for the TikTok application
  Docs/REPORT.md                     session log
```

## Rules (apply to every file and every session)

- Stream keys, passwords, and account emails never go in this repo.
- No real full names, school, street, or birth dates anywhere on stream or in overlays.
- Every account country is United States.
- Pink is the brand colour. Keep it on the overlays.
- Commit after every session on the `msi-laptop` branch.
- After every session update `Docs/REPORT.md` and tell Naomi in one short message.
