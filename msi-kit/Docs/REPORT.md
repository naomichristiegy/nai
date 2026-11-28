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

## Session 2 (2026-11-28, cloud session, MSI still not reachable)

**Asked:** Streamlabs scenes for the "Shaggy & Justus Rock" Fortnite stream (main page, BRB, end, pet transitions), and
the TikTok LIVE application through Streamlabs with screenshots.

**Done (files under `Streaming/streamlabs/`, tested in the cloud container with placeholder pets):**
- Four overlay pages (Main with countdown, Live top-left pill + pet badge, Be Right Back, Ending), pink brand, pets loaded from `overlays/pets/pets.js`.
- Pet stinger transition: `stinger/make-stinger.ps1` (ffmpeg, VP9 with alpha, 1.5 s, transition point 750 ms). A placeholder `stinger.webm` is committed.
- `ShaggyJustusRock.json` scene collection + `install-streamlabs-scenes.ps1`; `02-install-streaming.cmd` now also installs Streamlabs Desktop.
- `screenshot.ps1` for the application screenshots. `README-STREAMLABS.md` has the TikTok LIVE application steps.

**Not done, needs the MSI or the account owner:**
- Real pet photos (placeholders are in `overlays/pets/`), running the installer, importing into Streamlabs, hotkeys.
- The TikTok LIVE application itself: it is submitted inside Streamlabs Desktop, signed in to the TikTok account, on the laptop.
  TikTok requires LIVE hosts to be 18+, so the applying account must be an adult's.
