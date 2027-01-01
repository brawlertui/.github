# BrawlerTUI · Frater branding kit
**Approved brand assets · 1 January 2027**

BrawlerTUI — Your work. Your look.  
Frater — Festina lente (Make haste slowly).

This kit records Finn’s approved brand assets. The initial animation atlas is an experimental reference, not a shipped library capability. The artwork is AI-assisted concept art processed into working assets; no claims are made about trademark clearance or exclusive rights. No other game characters, game artwork, or third-party fonts are used.

## Identity

Frater is an original stocky tortoise prizefighter. He has a high bronze shell with two diagonal scratches, short legs, an angular beak, coral boxing gloves and relaxed confidence. No ninja mask, belt, coloured bands or superhero proportions. The definitive 1992 Arcade design sets the identity.

| Style | Native size | Role |
|---|---:|---|
| Classic (1985) | 32 × 32 | Small icons and low-resolution terminals |
| Retro (1989) | 48 × 48 | Home-computer style splash screens |
| Arcade (1992) | 64 × 64 | Canonical mascot and general branding |
| Deluxe (1994) | 80 × 80 | Detailed banners and promotional graphics |

Every style is supplied as colour and two-colour monochrome. Background pixels are transparent. Monochrome uses ivory and charcoal, so for recolouring distinguish the two ink colours from transparency.

### Brand palette

| Token | Value | Role |
|---|---|---|
| Midnight charcoal-plum | #201C2B | Primary dark ground |
| Ivory | #F4DBA5 | Brawler lettering, primary light |
| Cyan | #44B8D1 | TUI lettering, primary accent |
| Coral | #E45A49 | Frater's gloves, occasional accent |
| Violet | #7659D6 | Secondary Arcade accent |
| Lavender | #8874D9 | Electric Dusk alternative |
| Raspberry | #E99EBA | Electric Dusk accent |

The brand is colourful; phosphor, ember, neon and other application palettes remain optional and independent of branding. Preserve semantic contrast and do not encode status by colour alone.

## Files and use

- artwork/: eight individually isolated transparent PNGs at reference resolution. These are for design and promotional graphics, not native sprites.
- sprites/: eight integer-grid PNGs. Render using nearest-neighbour at whole-number multiples; no smoothing, antialiasing or nonuniform stretching.
- wordmarks/: standalone custom grid lettering in SVG and transparent PNG, with and without tagline, in Arcade, Electric Dusk, light and dark. Wordmark glyphs are original geometric cells, not a third-party font. Use the exact casing BrawlerTUI. Use dark on light backgrounds, light or Arcade on dark. Leave clear space at least one capital letter stroke wide.
- avatar/: square proposed colour and monochrome Arcade avatars. Dark background and comfortable safe area for round cropping.
- animations/: two 320 × 400 transparent atlases and JSON metadata. Each 80 × 80 frame has a shared anchor (40,76). The fixed grid is four frames wide and five rows tall. Idle, walk, jab, victory, sleep occupy rows 0–4. Some frames repeat deliberately for timing. The GIF is a visual walk preview, not the source atlas.
- previews/: enlarged production asset proofs on a dark background.
- reference/: approved concept-direction sheets plus the AI-assisted isolated artwork and animation key pose source sheets.
- tools/: deterministic asset extraction, palette mapping, and integer-grid wordmark construction scripts.

## Rebuild

Requires Bash, ImageMagick 7, and Node.js. From this directory:

    bash tools/build-assets.sh
    node tools/build-wordmark.mjs
    node tools/render-wordmark.mjs

The source sheets remain untouched. Higher-resolution art is extracted by quadrant and alpha threshold; native PNGs are sampled using nearest neighbour and mapped to a bounded palette. The animation art uses independently generated key poses on a shared cell and baseline, so additional hand-pixel cleanup may be warranted to eliminate small visual shifts. This is an initial atlas, not an exhaustive game-quality animation library.

## Usage guidelines

- Use the mascot on the organisation profile, demonstrations, optional terminal splash screens, and tasteful Easter eggs when appropriate.
- Frater is not required for any application or library; never obscure actual state, input or information. Provide a static or disabled-motion alternative.
- The canonical name is BrawlerTUI; the official tagline is exactly “Your work. Your look.” His motto is “Festina lente — Make haste slowly.”
- Do not alter third-party rights notices or retain outdated branding as active identity.
- Future revisions, new artwork and avatar changes require Finn’s approval.
