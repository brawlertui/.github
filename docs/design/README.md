# Shared design documentation

**Status:** Approved guidelines, 30 December 2026. They guide the projects in this ecosystem and are not mandatory for third-party developers. Anything still called a candidate or proposed remains open. All implementation work remains subject to the relevant product roadmap and independent review.

Original, functional interfaces for Rust tools, in any visual style: readable terminal applications, native panels, contextual HUDs and programmable instruments. This profile owns the reusable design language, not individual adopters' desktop or distribution plans. Product-specific identity, layouts, system policy and engineering order belong to the respective product repositories. BrawlerTUI remains an ecosystem of independent products. Adopters can use, customise or replace this profile.

| Document | Purpose |
|---|---|
| [Creative direction](CREATIVE-DIRECTION.md) | Visual principles, product boundaries and the role of themes |
| [Frater](MASCOT.md) | The mascot, wordmark, palettes, sprite styles and approved asset kit |
| [Design system](DESIGN-SYSTEM.md) | Geometry, typography, semantic colour tokens and motion |
| [UX standards](UX-STANDARDS.md) | Keyboard interaction, surface selection, HUD lifecycle and accessibility |
| [Component catalogue](COMPONENT-CATALOGUE.md) | Proposed reusable components and a component specification template |
| [Reference screens](REFERENCE-SCREENS.md) | Original illustrative text wireframes with fictional data |
| [Visual capability brief](VISUAL-REFERENCES.md) | The long-term creative ambition: visual range, capabilities and who would own them |
| [Design review checklist](REVIEW-CHECKLIST.md) | Acceptance criteria, test evidence and review gates |

## Adoption and governance

- Use existing roadmap and product design documentation as the source of implementation scope and evidence.
- Keep independent tools independent. Share semantic behaviour without requiring identical layouts or runtime dependencies.
- Adopt the profile one working surface at a time. Do not replace existing configuration, branding, system services or themes without review and a recovery path.
- Add reusable capabilities where actual clients need them; do not promise a new crate or a release merely because a component is listed.
- Use actual measurements and verified provider capabilities. All reference screen data is fictional.
- New product-specific design documents can reference this index and explain justified exceptions; do not duplicate the entire shared standard.
- Do not enable CI, merge or release as a consequence of a design-only change.

The public project roadmaps for [the main library, Bruiser and Brawl](https://github.com/brawlertui/brawlertui/blob/main/ROADMAP.md) and [Rumble](https://github.com/brawlertui/rumble/blob/main/ROADMAP.md) inform the boundaries of this profile. This is not a substitute for those roadmaps or a certificate of accessibility or implementation completeness.
