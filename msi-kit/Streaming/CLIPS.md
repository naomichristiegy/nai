# Clips from the stream, ready to post

Every Justus Rock stream is also recorded locally (OBS: `Videos\JustusRock`, Streamlabs: `Videos\JustusRock` too once
section 1 is done). Clips come from that recording, never from re-downloading the VOD at platform quality.

## 1. Make sure the recording exists

- **Streamlabs:** Settings > Output > Recording: path `%USERPROFILE%\Videos\JustusRock`, format **mkv** (survives a crash),
  encoder NVENC H.264, quality **High**, 1080p60. Settings > General > **Automatically record when streaming** on.
- **Streamlabs Replay Buffer** (instant clips while live): Settings > Output > Replay Buffer on, 60 s. Hotkey Settings > Hotkeys >
  **Save Replay** = `Ctrl+Alt+S`. Press it right after a good moment; the last 60 s land in the same folder as `Replay ...mkv`.
- **OBS** does the same: Settings > Output > Replay Buffer, hotkey Save Replay.

## 2. Pick the moments

- During the stream a grown-up on the dashboard writes down timestamps in `Videos\JustusRock\clips.txt`: one per line,
  `HH:MM:SS  what happened` (for example `00:42:10  victory royale`). Elims, wins, funny reactions, pet cameos.
- **Streamlabs Highlighter** (Streamlabs Desktop > Highlighter tab) does this automatically for Fortnite: point it at the
  recording, it finds elims, knocks, deaths and the win, and offers each as a clip. Keep the ones that look good, export
  **Vertical** for TikTok / Shorts / Reels and **Horizontal** for YouTube and Twitch. It is the fastest route; the script below
  is the manual fallback and the way to clip anything Highlighter misses (reactions, chat moments).

## 3. Cut and format with the script

`Streaming\clips\make-clip.ps1` cuts one clip out of a recording with ffmpeg (installed by `02-install-streaming.cmd`;
if `ffmpeg` is missing, `winget install Gyan.FFmpeg`) and writes two files, both with the recording's audio:

| Output | Size | Posts to |
|--------|------|----------|
| `<name>-landscape.mp4` | 1920x1080, 60 fps, H.264, AAC | YouTube, Twitch clip replacement, X |
| `<name>-vertical.mp4` | 1080x1920, 60 fps: blurred full-frame background, gameplay fitted in the middle, pink JUSTUS ROCK caption at the top | TikTok, YouTube Shorts, Instagram Reels |

Examples (PowerShell, in the kit folder):

```powershell
.\Streaming\clips\make-clip.ps1 -Recording "$env:USERPROFILE\Videos\JustusRock\JustusRock 2026-11-30 19-02-11.mkv" -Start 00:42:10 -Length 25 -Name victory-royale
.\Streaming\clips\make-clip.ps1 -Recording "...\Replay 2026-11-30 19-30-00.mkv" -Start 00:00:35 -Length 20 -Name pet-cameo -Caption "SHAGGY SAYS HI"
```

Clips go to `Videos\JustusRock\clips\`. Length rules: TikTok and Reels do best at 15 to 30 s, Shorts under 60 s, YouTube up
to about 2 min. Cut 1 s before the moment, end 2 s after the reaction.

## 4. Check before posting (every clip)

1. Watch it once with sound. No full names on screen, no party chat with strangers, no stream key or desktop visible.
2. Vertical version: the game action is inside the middle 1080x1350 so the TikTok UI (right-side buttons, bottom caption) does not cover it.
3. Caption: say what happens plus the game, and `#fortnite #justusrock`. No school, street, age, or location tags.
4. Post from the Justus Rock accounts only, country United States. A grown-up posts or approves every clip.
5. Keep the mkv recordings for 30 days, then delete; keep every exported clip.
