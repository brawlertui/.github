# Creative direction

**Status:** Approved guidelines, 30 December 2026. They guide the projects in this ecosystem and are not mandatory for third-party developers. Approval is not a release commitment or a claim that the described components exist. Anything still called a candidate or proposed remains open. Jupiter Mission's tools stay independent, customisable and useful with other visual styles.

See the [design documentation index](README.md).

This is a shared, optional design language for Jupiter Mission tools and adopters, not merely a theme for individual applications. The desired result is original Rust software that feels like an instrument: responsive, precise, atmospheric, purposeful and keyboard-first.

Develop a recognisable original vocabulary. Do not recreate another product's interface, or use its trademarks, artwork, logos or sounds.

| Principle | Where it applies |
|---|---|
| Industrial utility: dense yet ordered instrumentation that works in one colour | System diagnostics, compact status panels, terminal-first controls |
| Analytical displays with careful framing | Image inspection, data exploration and media tools |
| Vector geometry and trajectories | Orbital charts, spatial navigation, constellation maps |
| Display character kept separate from terminal behaviour | Optional presentation effects, after terminal foundations are proven |
| Real telemetry and contextual tools around a terminal | On-demand diagnostics, project-aware inspectors and connected instruments |

Credit upstream projects when their work is used, and check the exact licence before reusing code or assets.

### What matters most

1. **Design first.** A strong design is structure, typography, hierarchy, interaction and clarity, not a collection of colour schemes.
2. **Keyboard first, not keyboard only.** Every essential action is reachable without a pointer; mouse and touchpad are welcome.
3. **Terminal centred.** CLI and TUI are first-class, not lesser alternatives. Native UI serves tasks where pixels, visualisation or rich interaction genuinely help.
4. **HUDs on demand.** Status and quick actions appear when useful and disappear when finished. A bar or persistent panel is optional and justified by a task.
5. **Instrument, not decoration.** Every meter, graph, line, alert and label must convey something meaningful. Decorative artwork belongs in deliberate artwork surfaces, not in the way of work.
6. **Truthful state.** A connection, meter, progress indicator, process, agent or repository status reflects measured or explicitly declared state. Unknown is not zero; disconnected is not failed; pending is not complete.
7. **Independent products, coherent family.** Jupiter Mission libraries remain independently useful and customisable. Adopters may apply a coherent visual and interaction language without mandating the same look in third-party apps.
8. **Rust-first and practical.** Keep proven foundations (Linux, Wayland, established upstream crates) where appropriate. Reusable first-party capabilities belong in Jupiter Mission. Adopt them only after working evidence, not a promise of future compatibility.

### Brand and product expression

Jupiter Mission's existing identity, product names and public tagline stay intact: **Open-source tools for making things. Useful on their own, better together.** The shared visual language belongs in structure, typography, precise geometry, purposeful data and consistent interaction rather than a mandatory palette or common chrome. Each product remains independently useful and recognisable. Preserve the identity masters; do not substitute typed wordmarks or redesign logos as part of an interface change.

Adopters own their desktop layout, distribution policy, system controls and branding. MoonPie is a desktop project under the Jupiter Mission umbrella with its own identity. No library requires MoonPie. Barless and spatial environments can use the same reusable components as ordinary desktops. Product-specific choices about a drop-down console, workspace layout, session changes and deployment belong to the respective product documentation. This profile does not authorise compositor or service replacement.

### Themes are subordinate to the design

Jupiter Mission's own example themes may change, grow or be retired as the design develops. This covers only the examples in Jupiter Mission's own repositories. An adopter's themes belong to that adopter.

For the examples, a few excellent palettes are better than many inconsistent ones. Working in one colour is a useful check, not a requirement. Colourful designs are equally welcome.

Nothing here gives permission to remove installed themes, change user settings or rewrite a working theme engine. Retire an example theme only through an explicit, owner-approved change with a way back, and keep existing configurations working.

## Product boundaries

Jupiter Mission is an independent Rust ecosystem. This profile is for original instrumentation-style interfaces: coherent first-party examples, not mandatory styling for downstream users. MoonPie and Phospher make their own design choices. Reusable first-party capabilities belong here; adopter-specific application behaviour, architectural choices and product identity stay with each adopter. Respect current configurations and system services until a separately reviewed replacement is ready. Theme removal or migration requires an explicit decision and safe recovery.

## Project responsibilities

- Bruiser: the terminal drawing core: cells, buffers, geometry, style, backend and input.
- Brawl (Phase 1 complete): terminal widgets, controls and themes, built on Bruiser.
- Gristle: retired. It is kept working for the projects that still use it.
- Rumble: native pixel layout, windows, panels and HUDs. The existing Gristle page window stays until a reviewed migration; native layouts are not required to use a terminal grid.
- Ruckus: terminal emulation, typography, keyboard, shell and editor compatibility.
- Domino: project and Git status presentation, with truthful and read-only initial inspection.
- Strider: session discovery and workspace management, according to verified provider capabilities.
- Blutto: planned CLI infrastructure.
- Adopters own their data providers, security policy, application-specific layout and orchestration.

See the [component catalogue](COMPONENT-CATALOGUE.md) for proposed ownership and maturity boundaries. Existing project roadmaps remain the engineering authority.
