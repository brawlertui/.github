# Visual capability brief — BrawlerTUI

**Status:** Finn agreed the creative direction on 1 January 2027. **This is inspiration and a long-term ambition, not a specification, a deadline or a checklist.** It does not say that anything here exists, and it commits to no release, application or repository. Each product's own roadmap decides what is built and when.

**Your work. Your look.** BrawlerTUI should enable expressive, responsive, keyboard-first applications in many styles without mandating one visual identity, terminal emulator or desktop environment.

## Two paths

BrawlerTUI grows along two paths, and neither comes at the expense of the other:

- **Practical engineering:** performance, correctness, compatibility, reusable widgets and genuinely useful applications.
- **Creative exploration:** pixel art, sprites, animation, vector graphics, visualisers, expressive themes and experimental rendering.

Production code is held to a rigorous standard. Experiments are free to be adventurous, and meet that standard when they move into a library.

## Where this comes from

This brief draws on 68 concept images that Finn collected. They are kept privately, because some show older names, other people's marks or invented data. They are not BrawlerTUI artwork or screenshots of real software. Do not copy another product's interface, assets, logos or characters. For Frater, use only the approved [branding kit](../../assets/branding/README.md).

## Visual range

- Green and amber phosphor; orange/white industrial instruments; monochrome and limited-colour screens.
- C64- and DOS-inspired blue, ZX Spectrum-inspired primary colours, ANSI/BBS palettes.
- Cyan/magenta neon, cyberpunk contours, warm gold science-fiction consoles.
- Full-colour arcade pixel art, gradients, sprites and playful original icons.
- Modern restrained dark palettes and high-density multi-pane workspaces.

Themes belong to users and adopters; provide semantic roles, custom palettes, border styles, contrast, focus and non-colour status indicators. Brand colours are separate from application themes. CRT bloom, curvature, scanlines and font effects are optional renderer-level experiments, not prerequisites for portable TUI applications.

## Capability targets

See the [component catalogue](COMPONENT-CATALOGUE.md), [design system](DESIGN-SYSTEM.md) and [review checklist](REVIEW-CHECKLIST.md). These are target capabilities, not a claim of completeness.

| Family | Reference-driven capabilities |
|---|---|
| Layout | Responsive split panes, grids, tabs, stacked panels, modal overlays, dynamic status areas, clipping, wrapping, viewport and scrollbars |
| Navigation and input | Focus traversal; keyboard and pointer; command palette, menu, shortcuts, search, filters, sortable lists, tree expansion, selection, text/password input, checkbox, sliders and confirmation |
| Structured data | Tables with aligned numeric columns, trees with embedded meters, files and preview panes, message views, logs, Git diff/commit history, calendar, editable text |
| Telemetry | Horizontal/vertical bars, segmented gauges, sparklines, time series, filled area, stacked bars, histogram, pie/donut, radial dial, labelled axes, missing/stale data |
| Audio visuals | Spectrum and waveform, VU/peak meters, logarithmic frequency scale, time/volume controls, real metadata; FFT or audio provider owned by consuming app |
| Graphics | Character and subcell canvases, line/arc/circle/polygon shapes, colour gradients and palette transforms, bitmap text, original icons, images and transparent sprite sheets |
| Motion | Optional time-based animation, sprite frames, spinners, transitions, animated charts and visualisers, particles, starfields; bounded work, static/reduced-motion alternatives |
| System surfaces | Contextual launcher, status HUD, clock, weather, calendar, terminal-centred multi-window workspace and optional background art |

## Renderer strategy and provisional ownership

1. **Bruiser:** Independent immediate-mode, Unicode-aware terminal core; stable frame and cell semantics, clipping, damage/diff output, input and resizes per its actual roadmap.
2. **Brawl:** Reusable widgets, themes and data visualisation, in portable cells where possible, with deterministic fixtures. The application keeps its own state, layout, focus and keys, as Brawl's architecture sets out.
3. **Rumble:** Explore graphics, canvas, image/sprite animation and native surfaces where consumer requirements justify them. Respect existing Wayland/native scope and dependencies; define interfaces and migration only after a code/roadmap review. Do not implement a second competing widget stack without evidence.
4. **Ruckus:** Independent terminal emulator; investigate pixel graphics protocols, rendering performance and optional CRT treatment only as concrete requirements arise. Preserve terminal compatibility and test in ordinary terminals first.
5. **MoonPie:** Independent window/compositor and contextual HUD policy when relevant. This brief does not ask for a permanent bar or dock, or introduce a dependency from toolkit libraries to MoonPie.
6. **Blutto:** Remains planned CLI tooling. No new package, dependency or compatibility commitment arises from this brief.

Portable terminal cells, Unicode block/Braille subcells and capability-negotiated image protocols offer different graphics fidelity. Standard terminals cannot guarantee per-pixel compositing, arbitrary fonts, bloom, layered translucency or smooth vector paths. Choose fallback representations, test capability detection, avoid silently requiring a specific terminal, and keep exact pixel rendering optional. Avoid relying on emoji or custom fonts for critical semantics.

## Possible showcases

In no particular order. Product roadmaps decide the order.

| Example client | Shared capability to prove |
|---|---|
| Scanner | Stable selection and row identity, live/stale values, signal bars, channel charts |
| System monitor | Real CPU/RAM/disk/network sampling, bounded history, responsive chart+table, accessible alerts |
| Disk tree | Expand/collapse, lazy traversal, correct units and totals, cancellation, inline bars |
| Radio | Station selection, transport controls, real stream metadata, time-based charts and optional image/animation; no bundled protected music |
| Tasks or mail | Editable forms, search/filter, panes, keyboard focus and recoverable operations |
| Git | Read-only status, commits, diff and graph first; confirm mutating operations |
| Sign-in or splash | Optional sprite, password masking, focus feedback, proper OS authentication boundary; mock data only in demos |
| Gallery | Reusable deterministic fixture gallery, theme switching, responsive layouts, fallback and optional graphics/animation demos |

These are candidate use cases, not commitments to BrawlerTUI-owned applications. Personal applications may remain independent consumers.

## Acceptance and review

- Compare implementation against the current repository state and roadmaps; classify each capability as implemented/verified, implemented-unverified, partial, planned or not yet scoped.
- Keep the toolkit independent (no direct or transitive dependency on another TUI framework); preserve public APIs and existing release/compatibility work.
- In the libraries, make small consumer-driven slices: a real task, data contract, minimum layout, input/resize semantics, performance budget, tests, screenshots and physical checks in ordinary terminals as well as Ruckus where relevant.
- Validate real readings, units, data freshness and missing/error/empty states. The concepts contain fictional values and are never test or security truth.
- Bound memory, CPU, frame queues and sampling; stop unnecessary updates when hidden, keep terminal input responsive, handle fractional scale and Unicode width, and respect reduced motion.
- Gallery fixtures must use clearly labelled simulated data and must not change the user's system, open unwanted windows, or steal focus during automated checks.
- Update product roadmaps only through reviewed changes; do not merge, publish, enable CI or start implementation from this brief alone.

## Where things stand

Checked on 2 January 2027: Bruiser 0.1.2, Brawl 0.1.1, and Rumble at `914473d`. The stages are in the [BrawlerTUI roadmap](https://github.com/brawlertui/brawlertui/blob/main/ROADMAP.md).

| Capability | Status |
|---|---|
| Panels, lists, wrapped text, gauges, progress bars and optional themes | Implemented and tested in Brawl |
| Time-series charts (line, area and mirrored, drawn in braille) and data palettes | Implemented and tested in Brawl, since 0.1.1 |
| Full colour, changed-cells-only drawing, keyboard, mouse and resizing | Implemented and tested in Bruiser |
| Native Wayland panels, meters and HUDs | Early code in Rumble |
| Tables, tabs and text input | Planned for Brawl, in Stage 2 |
| Trees, checkboxes, menus and dialogs | Planned for Brawl, in Stage 4 |
| Other charts and general braille drawing | Planned for Brawl, in Stage 5. Possible on Bruiser now, drawn by the application |
| Large lettering | Possible on Bruiser now, drawn by the application. No library support yet |
| Sprites | Planned for Rumble, in Stage 7. Possible on Bruiser now, drawn by the application |
| Images inside a terminal | Not supported yet. Planned for Rumble, in Stage 7, after a design review |
