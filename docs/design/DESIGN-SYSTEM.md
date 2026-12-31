# Design system

**Status:** Approved guidelines, 30 December 2026. They guide the projects in this ecosystem and are not mandatory for third-party developers. Approval is not a release commitment or a claim that the described components exist. Anything still called a candidate or proposed remains open. BrawlerTUI's tools stay independent, customisable and useful with other visual styles.

See the [design documentation index](README.md).

### 3.1 Geometry, hierarchy and density

Sharp rectangular framing, aligned labels, restrained separators and consistent spacing are the default. Use one purposeful primary region per surface; secondary panels support it. Avoid card-within-card layouts, excessive borders, redundant headings, badges without meaning and fictional serial numbers. Negative space makes precise geometry readable.

| Property | TUI (terminal cells) | Native UI (logical pixels) | Web / documentation |
|---|---|---|---|
| Layout | Integer cell grid; never split a grapheme | Independent pixel layout | Responsive flow, readable measure |
| Spacing | 1 cell inner gap; 2 for group separation where space allows | Proposed 4/8/12/16/24/32 scale | Content-driven spacing, usually 8/16/24 |
| Border | Single line or ASCII fallback | Usually 1 logical px; test pixel alignment | Thin, restrained or none |
| Radius | Square geometry | Square first-party default; brand art may differ | Respect product identity; no rounded-card clutter |
| Text | Terminal font and user's size | Legible technical face; use mono for data | Product-approved typography; normal reading comfort over density |
| Target | Keyboard focus first; adequate row selection | Generous interactive hit area; aim for at least 44 logical px for touch-oriented controls and 24 minimum where appropriate | Comfortable keyboard/pointer targets; allow zoom |

Density modes are optional. A compact inspector may display more data than a narrow HUD, but must not sacrifice legibility. Design at the smallest supported size first. Collapse less important panels, use explicit scrolling, and preserve the primary action; never clip the label or hide the focus indicator. No fixed pixel layout that fails when fonts scale.

### 3.2 Typography and numerals

- Monospaced typography is preferred for code, commands, status values, tables, clocks and aligned measurements. Use a readable face for prose when the product benefits from it.
- Brand wordmarks are artwork, not body text. Preserve existing licensed masters; confirm provenance for any new font or icon set.
- Prefer tabular numbers in live readouts; align numeric columns by unit or decimal where helpful.
- Use uppercase for short instrument labels when legible; not for all messages or paragraphs.
- Keep labels clear: CPU, Memory, Battery, Storage, Network. Explain units, abbreviations and time ranges as needed.
- Handle Unicode combining marks, wide CJK characters, emoji and bidirectional text safely. Never count bytes as display cells. Avoid icon-only controls; offer a text or ASCII equivalent.
- Apply text truncation only with a way to reveal the full value; preserve meaningful path components and branch names.

### 3.3 Semantic colour tokens

Colour is a skin on a stable interface. Components consume semantic roles, not hardcoded accent hues. A theme must define and test all roles. The following **candidate reference palette** is an original starting point for first-party fixtures, not an approved default or a replacement for any product's existing theme.

| Token | Candidate hex | Purpose |
|---|---|---|
| canvas | #090F12 | Main background |
| panel | #121C20 | Surface |
| text | #C6DED8 | Primary text |
| muted | #819C98 | Secondary text |
| border | #52736D | Meaningful boundary / separator |
| accent | #8EDAC4 | Selected or highlighted data |
| focus | #A9F0DC | Keyboard focus |
| success | #8EDAC4 | Complete / healthy, with label |
| warning | #EFCA78 | Needs attention, with label |
| danger | #F2A09A | Error / destructive, with label |
| info | #94C8F5 | Informational state |
| selection_bg | #25423C | Selected row |
| selection_fg | #E2F5ED | Selected row text |

Candidate companion families: rich multicolour, monochrome phosphor green, warm ember, bright neon, industrial amber, cool cyan and a neutral light/high-contrast profile. All are optional, and none is the default for other people's work. Keep their typography, borders, hierarchy and interaction identical. BrawlerTUI's own example palettes may be adapted or retired after testing and owner approval. Adopters' palettes are their own. A single strong design profile is sufficient for early development.

A theme is approved on evidence: text/background combinations, selected states, focus, icons and meaningful chart marks are evaluated in actual rendering. Use 4.5:1 for ordinary text, 3:1 for large text and meaningful non-text boundaries as design targets; use a higher contrast option where possible. For terminal palettes, verify the actual emulator mapping and fallback. Do not claim accessibility compliance solely from hex values or screenshots. Do not use colour alone for status.

A selected row uses a tint and a subtle indicator, such as a small marker or a change in text weight. The indicator must still be clear in a one-colour theme, must not move the text, and must look different from keyboard focus.

Suggested interchange shape (illustrative, not an implemented API):

```toml
version = 1
name = "instrument-reference"
[colors]
canvas = "#090F12"
panel = "#121C20"
text = "#C6DED8"
muted = "#819C98"
border = "#52736D"
accent = "#8EDAC4"
focus = "#A9F0DC"
success = "#8EDAC4"
warning = "#EFCA78"
danger = "#F2A09A"
info = "#94C8F5"
selection_bg = "#25423C"
selection_fg = "#E2F5ED"
[motion]
enabled = false
```

Use existing theme contracts first. A new schema or crate requires a real second adopter, compatibility review and approval. Theme settings should remain separate from application data and privilege.

### 3.4 Iconography, artwork and motion

Use original simple line, filled, pixel or vector icons depending on surface. Prefer recognisable silhouettes at the actual rendered size. Avoid copying fictional icon sets, film props or distinctive third-party logos. Maintain a source/author/licence record for distributable fonts, icons, artwork and animations. Use SVG masters for original vector assets where appropriate, with raster exports at required sizes. Supply text alternatives.

Motion communicates a transition, updated data, loading or focus. Avoid decorative flicker, fast flashing, fake progress, fake scan lines over small text, constant starfields behind working text, heavy glow and gratuitous bloom. A CRT effect may be an optional artwork/reading choice only if it preserves contrast and can be disabled. Provide reduced-motion/static equivalents. When the HUD is closed, stop work that exists only to draw it. Do not add sound effects unless useful, optional and original/licensed.

### 3.5 Display character and instrumentation

Keep the display treatment distinct from the semantic colour theme and the underlying application state. Optional phosphor-like glow, a restrained scanline treatment or pixel quantisation can be explored in a renderer after its core behaviour is reliable. A clear, crisp and static display is the baseline; no effect is required to identify a status, read text or use a control. Flicker, jitter, curvature, persistent trails and other distortions are not everyday defaults. Avoid moving or disguising the actual text, pointer targets or security prompts. Keep effects off on trusted authentication and lock surfaces. Provide a simple off switch; measure the cost at the same scale and on the same hardware before proposing adoption. Do not change Ruckus's rendering architecture or existing theme defaults just to add effects.

For data graphics, prefer small, meaningful marks: aligned segmented bars, labelled axes, sparklines with time ranges, waveforms with units, and topology lines representing actual links. Use pixel, braille or block characters where they improve terminal resolution; use native pixels or vectors when the task needs them. Offer an ASCII/text summary and avoid requiring a special terminal, font, image protocol or glow. When native and terminal variants exist, share the meaning and interaction, not necessarily the geometry.
