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

## Session 3 (prepared 2026-11-30 in a cloud session, not on the MSI)

**Ask:** stream to TikTok from Streamlabs by logging in with the TikTok account, instead of pasting a stream key.

**Done (files, ready to run):**
- `scripts/04-install-streamlabs.cmd`: Streamlabs Desktop via winget, download page fallback, next-steps printout.
- `Streaming/TIKTOK-STREAMLABS.md`: TikTok's rules (18+ host, ~1,000 followers, 50% gaming for third-party software,
  US country), Streamlabs TikTok login, where the "Apply for TikTok LIVE Permission" button is, what to put in the form,
  going live after approval (portrait canvas or Dual Output, moderation), and the LIVE Studio key fallback until approved.
- README step 8 and STREAM-SETTINGS section 3 point at the new file.

**Not possible from here:** granting the permission itself. Only TikTok approves it, after the application is
submitted from Streamlabs on the laptop with the grown-up's TikTok account. The Streamlabs and TikTok help sites
were not reachable from the cloud container, so the steps come from the April 2024 Streamlabs announcement text and
2025/2026 third-party guides; check the button names against the live app.

- Also asked: clips from the stream to post. `Streaming/CLIPS.md` (recording settings, Replay Buffer hotkey, Streamlabs
  Highlighter for automatic Fortnite clips, posting checklist) and `Streaming/clips/make-clip.ps1` (ffmpeg: one timestamp
  in, 1920x1080 landscape + 1080x1920 vertical with blurred background and pink caption out). The vertical filter graph was
  tested in the container on a generated 1080p60 file; the PowerShell wrapper itself has not run on Windows yet.
  `02-install-streaming.cmd` now installs ffmpeg too. Naomi's pasted TikTok LIVE access form URL is in both Streamlabs docs.

**Next session (on the MSI):** run `scripts\02-install-streaming.cmd` (now also Streamlabs + ffmpeg), log in with TikTok,
click Apply (or open the form URL in the browser), use the key route from LIVE Studio until approval, and after the first
stream run `make-clip.ps1` on the recording.
