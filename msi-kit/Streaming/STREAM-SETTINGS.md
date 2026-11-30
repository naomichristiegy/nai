# Justus Rock: Fortnite stream settings for the MSI laptop

Everything here assumes an RTX laptop GPU with NVENC, the `JustusRock` OBS profile from
`install-obs-profile.ps1`, and the laptop plugged in on **Discrete Graphics Mode** (MSI Center).

## 1. Fortnite settings (in game, Settings > Video)

| Setting | Value | Why |
|---------|-------|-----|
| Window mode | Windowed Fullscreen | lets OBS Game Capture hook cleanly and alt-tab without black frames |
| Resolution | native laptop (1920x1080 or 2560x1440) | |
| Frame rate limit | 120 (or 144 to match the panel) | leaves GPU headroom for NVENC; uncapped starves the encoder |
| Rendering mode | Performance (Alpha) for max fps, or DX12 for looks | Performance mode gives the smoothest stream on a laptop |
| Quality presets | Low view distance off: View Distance Epic, everything else Low/Medium | see enemies far, keep fps |
| NVIDIA Reflex | On + Boost | lower input lag |
| Show FPS | On | you can read frame drops on stream |

Settings > Game: turn **Hide Other Player Names** on if you don't want random names on the recording.

## 2. OBS encoder (Settings > Output, Advanced mode, Streaming tab)

| Setting | Twitch | YouTube | TikTok LIVE | Kick |
|---------|--------|---------|-------------|------|
| Encoder | NVIDIA NVENC H.264 | NVENC AV1 (RTX 40/50) else H.264 | NVENC H.264 | NVENC H.264 |
| Rate control | CBR | CBR | CBR | CBR |
| Bitrate | 6000 kbps (8000 if Partner/Enhanced) | 9000 to 12000 kbps | 4000 to 6000 kbps | 6000 to 8000 kbps |
| Keyframe interval | 2 s | 2 s | 2 s | 2 s |
| Preset | P5 (Slow, Good) | P5 | P5 | P5 |
| Tuning | High quality | High quality | High quality | High quality |
| Multipass | Two passes (quarter res) | Two passes (quarter res) | Two passes (quarter res) | Two passes (quarter res) |
| Profile | high | high / main (AV1) | high | high |
| Look-ahead | off | off | off | off |
| Psycho visual tuning | on | on | on | on |
| B-frames | 2 | 2 | 2 | 2 |

Rule of thumb: total bitrate (video + 160 kbps audio) at most **70% of measured upload**. If the laptop's
upload is under 10 Mbps, stream 1080p **at 30 fps** or 936p60 instead of 1080p60. Settings > Video >
Output (Scaled) Resolution 1664x936, downscale filter Lanczos.

## 3. Streaming to several socials at once

OBS streams to **one** destination natively. For Justus Rock on several platforms at the same time pick one:

1. **Aitum Multistream** (free OBS plugin, encodes once per destination on NVENC; fine for 2 destinations on a laptop).
2. **Restream.io** or **Streamlabs Multistream** (cloud relay, one upload from the laptop, they fan out; the free tiers add a watermark or limit platforms).

Platform rules to know: TikTok LIVE needs an 18+ host account and usually 1,000 followers, and prefers portrait,
so set up a second 1080x1920 **canvas** (OBS Vertical Canvas plugin by Aitum) if TikTok matters.
To stream to TikTok by **logging in** instead of pasting a key, use Streamlabs Desktop: `TIKTOK-STREAMLABS.md`.
YouTube and Twitch are fine with the 16:9 canvas as-is.

## 4. Audio

- Mic: `JustusRock` scene collection already has Noise Suppression (RNNoise), Compressor, Limiter on the Mic source.
- Game Audio is at 60% so the voice sits on top. Nudge in the Audio Mixer, not in Fortnite.
- Fortnite voice chat: Settings > Audio > Voice Chat Output = headphones, and mute it in Windows Volume Mixer for the
  OBS "Game Audio" track if other kids' voices should not go to the stream.
- Music: only tracks cleared for streaming (Twitch Soundtrack, YouTube Audio Library, Epidemic). No radio rips.

## 5. Going-live checklist

1. Plug in. Ethernet in. Close Chrome tabs, Discord screen share off.
2. Run `scripts\03-stream-check.ps1`, fix every FIX line.
3. Open Fortnite first, land in the lobby, then open OBS (Game Capture hooks faster).
4. OBS: Profile = JustusRock, Scene Collection = JustusRock, right platform in Settings > Stream.
5. Scene "Starting Soon" > Start Streaming > wait for the platform dashboard to show the preview > switch to "Live - Fortnite".
6. Speak once, watch the Mic meter peak in the yellow, never red.
7. Keep the OBS stats dock open (View > Docks > Stats). Dropped frames above 1% = lower bitrate 1000 kbps.
8. Ending scene for 30 s, Stop Streaming, then Stop Recording. Local recording lands in `Videos\JustusRock` for clips.

## 6. Safety rules for the Justus Rock channels

- Stream keys live only in OBS. They never go in this repo, a screenshot, or a chat message.
- No full name, school, street, or birth date on stream, in the bio, or in overlays.
- Hide Other Player Names on. Party chat off unless everyone in the party is known.
- Chat moderation on every platform set to "followers only" plus the built-in word filters before the first stream.
- A grown-up checks the stream dashboard during every live session.
