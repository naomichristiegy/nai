# Shaggy & Justus Rock: Streamlabs Desktop scene kit

Four scenes for the Fortnite stream, pink brand, the pets on every screen, and a pet stinger transition.
Built in a cloud session with pink placeholder pets; nothing here has been run on the MSI yet.

| Scene | What is on it | File |
|-------|---------------|------|
| Main | "Shaggy & Justus Rock", Fortnite stream, countdown, pets along the bottom | `overlays/main.html` (`?min=5` sets the countdown) |
| Live - Fortnite | Fortnite game capture, mic, game audio, top-left name pill, a "pet of the moment" badge for 20 s every 2 min, hidden webcam slot | `overlays/live.html` |
| Be Right Back | big BRB, rotating lines, pets large | `overlays/brb.html` |
| Ending | thanks for watching, follow, pets | `overlays/end.html` |
| Transition | pink wipe, the three pets pop in, wipe out (1.5 s) | `stinger/stinger.webm` from `stinger/make-stinger.ps1` |

## 1. Put the pets in

1. Copy the pet photos into `overlays/pets/` (jpg or png, square crops look best, pets only, no people, no house number in the shot).
2. Open `overlays/pets/pets.js` and list them: file name and the pet's name as it should show on stream. Up to six show on the pages; the stinger uses the first three.
3. Build the transition: install ffmpeg once (`winget install --id Gyan.FFmpeg -e`, reopen the window), then right-click `stinger/make-stinger.ps1` > Run with PowerShell. A placeholder `stinger.webm` is included so the transition works before the photos arrive.

## 2. Install

1. Streamlabs Desktop: `winget install --id Streamlabs.Streamlabs -e` (step 3 of the kit README also installs it).
2. Right-click `install-streamlabs-scenes.ps1` > Run with PowerShell. It copies everything to
   `%LOCALAPPDATA%\JustusRock\streamlabs` and writes the scene collection where Streamlabs can import it.
3. Streamlabs Desktop > Settings (gear, bottom left) > Scene Collections > **Import from OBS**. Pick `ShaggyJustusRock`.
   If the import button is missing or the sources come in empty, add them by hand (two minutes):
   - For Main, Be Right Back, Ending: `+` > Browser Source > name it > **Local file** > the matching html in
     `%LOCALAPPDATA%\JustusRock\streamlabs\overlays`, width 1920, height 1080, tick "Shutdown source when not visible".
   - For Live - Fortnite: `+` > Game Capture (Capture specific window, Fortnite), then `+` > Browser Source > `live.html`
     1920x1080 on top, then Mic/Aux and Desktop Audio in the mixer.
4. Transition: Scene Transitions (bottom left) > `+` > **Stinger** > Video File = `%LOCALAPPDATA%\JustusRock\streamlabs\stinger\stinger.webm`,
   Transition Point = **750 ms**. Set it as the default transition.
5. Hotkeys (Settings > Hotkeys) so Justus can switch without alt-tabbing: F6 Main, F7 Live - Fortnite, F8 Be Right Back, F9 Ending.
6. Encoder, bitrate and audio: same as `..\STREAM-SETTINGS.md` (NVENC, CBR, 6000 kbps for Twitch, 2 s keyframes). In Streamlabs these are under Settings > Output, Advanced.

Order on stream: Main (countdown runs) > Live - Fortnite > Be Right Back when needed > Ending for 30 s > End Stream.

## 3. TikTok LIVE through Streamlabs (no stream key needed)

Streamlabs streams to TikTok without a stream key, but TikTok still has to grant the account **LIVE access**.
Streamlabs' own help says approval is entirely TikTok's call.

1. Streamlabs Desktop > Settings > Stream > Add Destination > **TikTok** > log in with the TikTok account that will stream.
2. If the account has no LIVE access, Streamlabs shows **Apply for TikTok LIVE Permission** (wording varies slightly by version).
   Click it: it opens TikTok's application page in the browser, signed in as that account. The same form opens directly at
   `https://www.tiktok.com/falcon/live_g/live_access_pc_apply/apply/index.html?apply_mode=8&lang=en-US` while logged in to TikTok.
   Fallback until approved, and what to do if the button never shows: `..\TIKTOK-STREAMLABS.md`.
3. Fill in TikTok's form. It asks about the account and the content you stream. Where it asks for examples or proof,
   attach screenshots: run `screenshot.ps1` while the Live - Fortnite scene is up (Fortnite in the lobby or a match) and
   one with the Main scene. They land in `Pictures\JustusRock\screenshots`. Look at each one before uploading: no stream key,
   no email, no full names, nothing from the Windows desktop.
4. Submit. The status shows in the same Streamlabs settings page; most reports say a few days.

Rules that affect this application:
- **TikTok LIVE hosts must be 18 or older.** The account that applies and goes live has to belong to an adult. If Justus is
  under 18, the application goes on a parent's account and the parent is the host of record.
- Since July 2025 Streamlabs-to-TikTok streams must be at least **50% gaming content**, or access gets revoked. Fortnite qualifies.
  If it is revoked, you can reapply after 14 days.
- There is no official follower minimum for the Streamlabs route. The 1,000-follower rule people quote is for the stream-key route.
- TikTok prefers portrait. The scenes are 16:9; if TikTok becomes the main platform, add a 1080x1920 Dual Output canvas
  in Streamlabs (Settings > Video > Dual Output) later.

## 4. Safety (same as the rest of the kit)

- Stream keys live only in Streamlabs. Never in this repo, a screenshot, or a chat message.
- No full names, school, street, or birth dates on stream, in overlays, or in the TikTok bio.
- Pet photos only in `overlays/pets`. Nothing with a person's face.
- A grown-up watches the dashboard during every live session.
