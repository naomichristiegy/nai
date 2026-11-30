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

## Session 2 (prepared 2026-11-30 in a cloud session, not on the MSI)

**Ask:** stream to TikTok from Streamlabs by logging in with the TikTok account, instead of pasting a stream key.

**Done (files, ready to run):**
- `scripts/04-install-streamlabs.cmd`: Streamlabs Desktop via winget, download page fallback, next-steps printout.
- `Streaming/TIKTOK-STREAMLABS.md`: TikTok's rules (18+ host, ~1,000 followers, 50% gaming for third-party software,
  US country), Streamlabs TikTok login, where the "Apply for TikTok LIVE Permission" button is, what to put in the form,
  going live after approval (portrait canvas or Dual Output, moderation), and the LIVE Studio key fallback until approved.
- README step 7 and STREAM-SETTINGS section 3 point at the new file.

**Not possible from here:** granting the permission itself. Only TikTok approves it, after the application is
submitted from Streamlabs on the laptop with the grown-up's TikTok account. The Streamlabs and TikTok help sites
were not reachable from the cloud container, so the steps come from the April 2024 Streamlabs announcement text and
2025/2026 third-party guides; check the button names against the live app.

**Next session (on the MSI):** run `scripts\04-install-streamlabs.cmd`, log in with TikTok, click Apply, then use the
key route from LIVE Studio until the approval notification arrives.
