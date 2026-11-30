# Justus Rock visual style reference: "neon club skins"

Source: a 34 s portrait TikTok (576x1024, 30 fps) from the account `_blackfortnite`, sent by Naomi
on 2026-11-28 as the look to follow. Four low-res frames are in `style-ref/` for reference only.
They are someone else's content: never post them, never put them in an overlay. Everything made
for Justus Rock must be original and generated or drawn fresh in this style.

## What the look is

- **Subject:** one photoreal person per shot, framed waist-up or full-body, centred, looking at camera
  or three-quarter, posed like a Fortnite lobby skin. Outfits are Fortnite-coded: bee suit, fur-trim
  jacket with gold chains, pinstripe suit with a chrome cyber arm, spiked shoulder gym set, leopard
  print with pink glasses, space buns and a rainbow tee. One clear colour story per outfit.
- **Setting:** luxury nightclub. Dark marble floor, gold pillars, velvet booths, chandeliers,
  blurred crowd far behind. Shallow depth of field so the subject pops.
- **Lighting:** warm key on the face, magenta and violet neon rim from behind, gold bokeh. Skin
  tones stay warm and natural; the neon lives in the background and on edges.
- **Pacing:** one skin per 3 to 4 s, hard cuts on the music beat, slight slow zoom on each still,
  watermark bottom-right, TikTok end card last.

## Palette sampled from the frames

| Role | Hex | Where it shows |
|------|-----|----------------|
| Deep black-plum base | `#0b040e` / `#170615` | floors, shadows, most of every frame |
| Violet neon | `#37063d` / `#631a5e` | rim light, LED strips, far wall |
| Magenta pop | `#7b5166` lifted toward `#ff3fa4` | neon edges, the watermark gradient |
| Warm gold | `#c88a64` / `#aa8777` | pillars, chains, key light on skin |
| Highlight | `#dbc1b0` / `#c4c0c2` | fur trims, white suits, catchlights |

**Justus Rock mapping:** keep the black-plum base and violet neon, push the magenta to the brand
pink `#ff3fa4` (the OBS scene backgrounds already use a pink near this), and use gold only as an
accent on text outlines and borders. That keeps the club look but reads as Justus Rock, not a copy.

## Where to use it

| Asset | How the style applies |
|-------|----------------------|
| OBS Starting Soon / BRB / Ending | black-plum gradient, violet neon edge glow, pink text with gold 8 px outline (swap the flat pink `color_source` in `JustusRock.json` for a PNG once made) |
| Webcam frame | thin pink-to-violet neon border with a soft outer glow |
| Channel banners and avatar | one original Justus Rock character in a Fortnite-coded outfit, club background, same lighting |
| Socials clips | portrait 1080x1920, 3 to 4 s per shot, cut on beat, slow zoom, pink Justus Rock watermark bottom-right |

## Prompt recipe (for Higgsfield or any image model, original characters only)

> photoreal portrait of an original video game character, [outfit in one colour story], posed like a
> battle royale lobby skin, luxury nightclub with dark marble floor, gold pillars and velvet booths,
> warm key light on the face, magenta and violet neon rim light, gold bokeh, shallow depth of field,
> 9:16 portrait, cinematic, 8k

Negative: logos, text, real celebrities, real brand characters, gore, weapons pointed at camera.

Rules from the kit still apply: no real private people, no copying an existing Fortnite skin
one-to-one (outfit "vibe" only), pink over gore, country United States on every account.
