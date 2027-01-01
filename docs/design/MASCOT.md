# Frater and BrawlerTUI branding

**Status:** Creative direction and the initial exported branding kit approved by Finn on 1 January 2027. The [branding assets and source files](../../assets/branding/README.md) accompany this guide.

See the [design documentation index](README.md).

BrawlerTUI is a terminal-focused ecosystem in Rust. Its tagline is **Your work. Your look.** Frater the turtle is its official mascot and the basis of its logo. His motto is **Festina lente — Make haste slowly.**

The former Jupiter Mission artwork and the earlier green turtle concepts are historical material, not active branding. The [historical artwork inventory](../../assets/identity/README.md) is retained unchanged.

## Character

Frater is an original vintage prizefighter tortoise, inspired by the visual constraints of 1980s and 1990s computer graphics, not any particular game character. He is stocky and weathered, with a high bronze shell, two diagonal shell scratches, warm muted skin, an angular beak and oversized coral boxing gloves. His confidence is quiet, patient and slightly mischievous. He has no ninja mask, headband, coloured limb bands, belt or superhero proportions.

The **Arcade (1992)** 16-bit design is the canonical reference. The same Frater can be rendered at four different levels of pixel detail.

| Style | Era | Native grid | Intended use |
| --- | --- | --- | --- |
| Classic | 1985 / 8-bit | 32 × 32 | Small icons and minimal terminal graphics |
| Retro | 1989 / home computer | 48 × 48 | Retro splash screens |
| Arcade | 1992 / 16-bit | 64 × 64 | Primary mascot, branding and animation |
| Deluxe | 1994 / arcade | 80 × 80 | Detailed illustrations and banners |

Each has full-colour and monochrome versions. Keep the pose, personality, shell and glove design recognisable. The monochrome version is suitable for icons and limited-colour displays.

## Wordmark and palette

Spell the name **BrawlerTUI**, as one word. The wordmark uses original chunky, squared pixel lettering; it can stand alone, or sit beside Frater. Use the tagline with its exact spelling and punctuation. Prefer the Arcade ivory-and-cyan wordmark on a dark ground; a monochrome light or dark version and an Electric Dusk lavender alternative are available as design directions. Do not stretch the wordmark, change its letterforms or recolour it arbitrarily. Leave clear space at least one capital stroke wide.

| Colour | Hex | Role |
| --- | --- | --- |
| Midnight charcoal-plum | `#201C2B` | Dark brand surface |
| Ivory | `#F4DBA5` | Brawler lettering |
| Electric cyan | `#44B8D1` | TUI lettering |
| Coral | `#E45A49` | Gloves and accent |
| Violet | `#7659D6` | Secondary Arcade accent |
| Lavender | `#8874D9` | Electric Dusk alternative |
| Raspberry | `#E99EBA` | Electric Dusk accent |

Brand colours do not govern application themes. Colourful interfaces are welcome, and phosphor, ember, neon and other styles are optional palettes. No signature phosphor-green branding. Maintain visual contrast and never use colour alone to communicate status.

## Asset formats

- Standalone high-resolution transparent PNGs for illustrations.
- Native-resolution transparent PNGs for sprites; integer pixel coordinates, binary alpha and nearest-neighbour scaling.
- Editable vector wordmark and transparent PNG exports, with and without the tagline, in primary and monochrome treatments.
- Square Arcade mascot avatar with safe space for circular cropping.
- An initial Arcade animation atlas has 80 × 80 cells, four frames per row and five rows (idle, walk, jab, victory, sleep). Colour and monochrome use the same geometry. It includes frame timing and anchor metadata; this is a review candidate, not a shipped library capability.

Keep source art and generated exports together when approved. Record derivation and provenance. Do not claim that concepts or first-pass sprites are final production assets before review, or claim trademark clearance.

## In applications

Frater can appear as an optional Easter egg, splash screen or demonstration. He must never obscure work, hide information or masquerade as real status. Motion must be optional, and a static or disabled-motion alternative available. None of the libraries requires the mascot, and users can choose their own visual identity.

## Review and publication

- The original mascot references and newly approved creative direction remain the design basis.
- The initial brand kit lives in [assets/branding](../../assets/branding/README.md). Its sprite atlas remains experimental; refine and test it before integration into products.
- Do not replace, redraw, restyle or publish mascot artwork, wordmarks, avatars or animations without Finn's design approval.
- Preserve existing licence terms and third-party notices. Do not revive Jupiter Mission branding as an active identity.
- The Arcade colour avatar and profile banner are the default organisation branding. Future avatar and profile-artwork changes require approval. This guide does not imply release or library code changes.
