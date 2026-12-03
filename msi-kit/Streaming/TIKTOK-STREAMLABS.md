# Justus Rock on TikTok LIVE from Streamlabs (no stream key)

Goal: Streamlabs Desktop goes live on TikTok by **logging in with the TikTok account**, so nobody has to
copy a stream key out of TikTok LIVE Studio every time. TikTok, not Streamlabs, grants that permission.
Nothing in this file can grant it; it gets the application in front of TikTok and keeps the key route
working until TikTok says yes.

## 0. What TikTok requires before it will say yes

| Rule | Detail |
|------|--------|
| Age | The TikTok account that logs in must belong to someone **18 or older**. TikTok LIVE is 18+ for the host, full stop. For the Justus Rock channel that means a grown-up's account is the one that streams; a grown-up is on the stream dashboard anyway (see `STREAM-SETTINGS.md` section 6). |
| Followers | No published minimum for the Streamlabs login route. The **1,000 followers** rule people quote is for the stream-key (LIVE Studio) route. An active channel elsewhere (Twitch, YouTube, Kick) helps the application. |
| Content | Since July 2025 TikTok asks third-party-software streamers (Streamlabs, OBS, Restream) to keep **at least 50% gaming content**. Fortnite is gaming, so the Justus Rock channel is fine as long as it stays mostly gameplay. |
| Country | United States, like every other Justus Rock account. Don't apply from a VPN. |
| Good standing | No recent Community Guidelines strikes on the account. |

Approval normally takes a few days to a couple of weeks and arrives as a TikTok notification plus the
"Go Live" button lighting up in Streamlabs. A refusal says when you can reapply (about two weeks), so apply early.

Scenes, overlays and the application screenshots live in `streamlabs/README-STREAMLABS.md`; this file is only about the permission.

## 1. Install Streamlabs Desktop

`scripts\02-install-streaming.cmd` already installs Streamlabs Desktop with everything else. If only Streamlabs is
missing, `scripts\04-install-streamlabs.cmd` (right-click, Run as administrator) installs just that and falls back to the download page. Streamlabs sits next to OBS; the OBS `JustusRock`
profile is still the fallback if Streamlabs misbehaves.

## 2. Log in with TikTok and apply (one time)

1. Open Streamlabs Desktop. On the welcome screen pick **Log in**, then choose **TikTok** as the platform.
   (Already logged in with Twitch or YouTube? Settings > Stream > **Connect** next to TikTok.)
2. Sign in with the grown-up TikTok account (QR code, phone, email, or Google all work). Approve the
   Streamlabs permissions screen.
3. Back in Streamlabs, Settings > Stream, TikTok row. One of three things shows:
   - **Go Live ready**: TikTok already granted native access. Skip to section 3.
   - **Apply for TikTok LIVE Permission** button: click it. It opens TikTok's third-party LIVE access form.
     Fill it in with the Justus Rock channel links (Twitch and YouTube), category **Gaming**, game **Fortnite**,
     software **Streamlabs Desktop**. Submit. Streamlabs keeps showing the button until TikTok approves.
     The form can also be opened straight in a browser while logged in to TikTok (same account):
     `https://www.tiktok.com/falcon/live_g/live_access_pc_apply/apply/index.html?apply_mode=8&lang=en-US`
     (apply_mode=8 is the PC / third-party software application). Fill it the same way: Gaming, Fortnite,
     Streamlabs Desktop, Twitch + YouTube channel links, United States.
   - **Server URL / Stream key** fields only: the account has LIVE Studio access but not Streamlabs
     native access. Still click **Apply** (the link is under the fields); use section 4 until approved.
4. Do not create a second TikTok account to try again faster. Duplicate applications from new accounts
   get both accounts refused.

## 3. After approval: going live with no key

1. Streamlabs > Settings > Stream > TikTok shows **connected** with no key fields. Nothing to paste, ever.
2. Settings > Output > Streaming: NVIDIA NVENC H.264, CBR, 4000 to 6000 kbps, keyframe 2 s, preset P5,
   profile high (same numbers as the TikTok column in `STREAM-SETTINGS.md`).
3. Settings > Video: TikTok is portrait. Either set the base canvas to **1080x1920** for TikTok-only sessions,
   or turn on Streamlabs **Dual Output** (Settings > Video > Dual Output) so the 16:9 canvas goes to Twitch
   and YouTube while a 9:16 canvas goes to TikTok from the same session. Dual Output encodes twice, so keep the
   TikTok side at 4500 kbps and 30 fps if the laptop runs hot.
4. Click **Go Live**. The Go Live window asks for title, **Game: Fortnite**, and audience setting. Set
   audience to **Everyone** only if the grown-up is on the dashboard the whole time; otherwise **Friends**.
5. The TikTok LIVE comments and gifts panel appears as a Streamlabs dock. Turn on **Moderation > Filter keywords**
   and **Mute comments from non-followers** before the first stream (safety rules, `STREAM-SETTINGS.md` section 6).
6. Ending: switch to the Ending scene, 30 s, **End Stream**. TikTok LIVE replays are off by default; leave them off.

## 4. Until TikTok approves: the stream-key route still works

1. On the laptop open **TikTok LIVE Studio** (TikTok's own app, not Streamlabs), sign in with the same account,
   pick **Stream via third-party software**, copy the Server URL and Stream key.
2. Streamlabs > Settings > Stream > TikTok > paste both. Streamlabs remembers them between sessions, so this
   is once per key, not once per stream; TikTok rotates the key only when you reset it or go idle for weeks.
3. Keys never go in this repo, a screenshot, or a chat. If a key leaks, reset it in LIVE Studio.

## 5. If the apply button never appears

- The account is under 18 by TikTok's records: nothing will unlock it. Use a grown-up's account.
- The account is set to a country other than United States: fix it in TikTok > Settings before applying.
- Streamlabs is an old build: Help > Check for updates. The TikTok integration shipped in April 2024; anything older has no TikTok option at all.
- Still nothing: log out of Streamlabs, log back in choosing TikTok as the **primary** platform (not a connected secondary), and look again.

## 6. Reconnect or refresh the TikTok login

Use this when Streamlabs says TikTok is disconnected, shows an expired-token error, or the Go Live button
stays greyed out after TikTok approved the account.

1. Streamlabs Desktop > Settings > Stream > TikTok row > **Disconnect** (or **Unlink**). If TikTok is not listed, skip to step 3.
2. Same screen > **Connect** next to TikTok. Sign in with the grown-up's TikTok account and tap **Authorize**.
3. If TikTok is the primary login and the refresh does not take: profile icon (top left) > **Log Out**, then on the
   welcome screen pick **Log in** and choose **TikTok** as the platform.
4. Read the TikTok row again: **Go Live ready** means the refresh worked; **Apply for TikTok LIVE Permission** means
   TikTok has not approved yet (section 2 and section 4 apply); still stale means Help > **Check for updates**, then repeat step 2.
5. Disconnecting never cancels a pending TikTok application; the application is tied to the TikTok account, not to Streamlabs.
