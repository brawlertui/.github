# Creative direction

**Status:** Approved guidelines, 30 December 2026. They guide the projects in this ecosystem and are not mandatory for third-party developers. Approval is not a release commitment or a claim that the described components exist. Anything still called a candidate or proposed remains open. Jupiter Mission's tools stay independent, customisable and useful with other visual styles.

See the [design documentation index](README.md).

This is a shared, optional design language for Jupiter Mission tools and adopters, not merely a theme for individual applications. The design direction draws on the industrial computer screens of *Alien*, the analytical displays of *Blade Runner*, the vector instrumentation of *Star Wars*, and the practical terminal interfaces enabled by Ratatui. The desired result is original Rust software that feels like an instrument: responsive, precise, atmospheric, purposeful and keyboard-first.

Take inspiration from design principles, not from exact movie screens, trademarks, fictional interfaces, characters, layouts, artwork, logos or sounds. Do not recreate a particular film prop or another product's interface. Develop a recognisable original vocabulary.

| Influence | Transferable principle | Original application |
|---|---|---|
| Alien | Industrial utility, dense yet ordered instrumentation, monochrome phosphor | System diagnostics, compact status panels, terminal-first controls |
| Blade Runner | Analytical displays, careful framing, cinematic atmosphere | Image inspection, data exploration and media tools |
| Star Wars | Vector geometry, trajectories, cockpit-style instrumentation | Orbital charts, spatial navigation, constellation maps |
| [Ratatui](https://ratatui.rs/) | Practical terminal layout, modular widgets, keyboard interaction | Reusable Brawl controls, dashboards, inspectors and CLI companions. A reference only, never a dependency |
| [Cool Retro Term](https://github.com/Swordfish90/cool-retro-term) | Configurable display character, separate from terminal behaviour | Optional phosphor-inspired presentation after terminal foundations are proven |
| [eDEX-UI](https://github.com/GitSquared/edex-ui) | Real telemetry and contextual tools around a terminal | On-demand diagnostics, project-aware inspectors and connected instruments |
| [DEX UI](https://github.com/seenaburns/dex-ui) | A visually coherent workspace around a functioning terminal | Original spatial overview and integrated instrument presentation |

### Research notes — 29 December 2026

- [Ratatui's widget examples](https://ratatui.rs/examples/widgets/) show charts, canvases, calendars, gauges and custom drawing. [Ratatui-image](https://github.com/ratatui/ratatui-image) shows how supported terminal graphics protocols and character-based fallbacks can coexist. Pictures in a terminal do not by themselves provide interactive native GUI embedding.
- Cool Retro Term's [renderer](https://github.com/Swordfish90/cool-retro-term/blob/master/app/qml/ShaderTerminal.qml) separates CRT-style effects from the terminal content. Learn from the separation, not its exact shaders, fonts, colour profiles or interface. Crisp text, predictable performance and ordinary application compatibility come first.
- eDEX-UI combines a terminal with system monitoring, a directory view that follows the shell, network visualisation and configurable presentation. Its [theme documentation](https://github.com/GitSquared/edex-ui/wiki/Themes) illustrates the value of separating typography, display and semantic state. The original project was archived in 2021; treat it as research, not a dependency or a supported desktop foundation.
- DEX UI demonstrates visual integration around a real terminal but was an art experiment with much of its displayed data not connected to system providers. Take the idea of a coherent workspace, not simulated telemetry or its layout.
- Existing independent terminal applications demonstrate viable workflows: [Impala](https://github.com/pythops/impala) uses iwd for Wi-Fi, [Bluetui](https://github.com/pythops/bluetui) works with BlueZ, [Wiremix](https://github.com/tsowell/wiremix) uses PipeWire, and [RMPC](https://github.com/mierak/rmpc) combines music browsing, terminal artwork and visualisation. Evaluate their interaction, provider fit and accessibility; do not copy their interfaces or change system backends just to adopt a UI.

These are influences, not forks, dependencies or feature promises. Credit upstream projects when their work is adopted and check the exact licence before reusing code or assets.

### What matters most

1. **Design first.** A strong design is structure, typography, hierarchy, interaction and clarity, not a collection of colour schemes.
2. **Keyboard first, not keyboard only.** Every essential action is reachable without a pointer; mouse and touchpad are welcome.
3. **Terminal centred.** CLI and TUI are first-class, not lesser alternatives. Native UI serves tasks where pixels, visualisation or rich interaction genuinely help.
4. **HUDs on demand.** Status and quick actions appear when useful and disappear when finished. A bar or persistent panel is optional and justified by a task.
5. **Instrument, not decoration.** Every meter, graph, line, alert and label must convey something meaningful. Decorative artwork belongs in deliberate artwork surfaces, not in the way of work.
6. **Truthful state.** A connection, meter, progress indicator, process, agent or repository status reflects measured or explicitly declared state. Unknown is not zero; disconnected is not failed; pending is not complete.
7. **Independent products, coherent family.** Jupiter Mission libraries remain independently useful and customisable. Adopters may apply a coherent visual and interaction language without mandating the same look in third-party apps.
8. **Rust-first and practical.** Keep proven foundations (Linux, Wayland, Ratatui, established upstream crates) where appropriate. Reusable first-party capabilities belong in Jupiter Mission. Adopt them only after working evidence, not a promise of future compatibility.

### Brand and product expression

Jupiter Mission's existing identity, product names and public tagline stay intact: **Open-source tools for making things. Useful on their own, better together.** The shared visual language belongs in structure, typography, precise geometry, purposeful data and consistent interaction rather than a mandatory palette or common chrome. Each product remains independently useful and recognisable. Preserve the identity masters; do not substitute typed wordmarks or redesign logos as part of an interface change.

Adopters own their desktop layout, distribution policy, system controls and branding. Starfield is a desktop project under the Jupiter Mission umbrella with its own identity, and Tenrin is a separate project. No library requires either. Barless and spatial environments can use the same reusable components as ordinary desktops. Product-specific choices about a drop-down console, workspace layout, session changes and deployment belong to the respective product documentation. This profile does not authorise compositor or service replacement.

### Themes are subordinate to the design

Jupiter Mission's own example themes may change, grow or be retired as the design develops. This covers only the examples in Jupiter Mission's own repositories. An adopter's themes belong to that adopter, and Tenrin Linux keeps all of its existing themes.

For the examples, a few excellent palettes are better than many inconsistent ones. The design should work in one colour, with no glow or wallpaper.

Nothing here gives permission to remove installed themes, change user settings or rewrite a working theme engine. Retire an example theme only through an explicit, owner-approved change with a way back, and keep existing configurations working.

## Product boundaries

Jupiter Mission is an independent Rust ecosystem. This profile is for original instrumentation-style interfaces: coherent first-party examples, not mandatory styling for downstream users. Starfield, Tenrin Linux and Phospher make their own design choices. Reusable first-party capabilities belong here; adopter-specific application behaviour, architectural choices and product identity stay with each adopter. Respect current configurations and system services until a separately reviewed replacement is ready. Theme removal or migration requires an explicit decision and safe recovery.

## Project responsibilities

- Bruiser: the terminal drawing core: cells, buffers, geometry, style, backend and input.
- Brawl (planned): terminal widgets, controls and themes, built on Bruiser.
- Gristle: frozen. It is kept working for the projects that use it.
- Rumble: native pixel layout, windows, panels and HUDs. The existing Gristle page window stays until a reviewed migration; native layouts are not required to use a terminal grid.
- Ruckus: terminal emulation, typography, keyboard, shell and editor compatibility.
- Domino: project and Git status presentation, with truthful and read-only initial inspection.
- Strider: session discovery and workspace management, according to verified provider capabilities.
- Blutto: planned CLI infrastructure.
- Adopters own their data providers, security policy, application-specific layout and orchestration.

See the [component catalogue](COMPONENT-CATALOGUE.md) for proposed ownership and maturity boundaries. Existing project roadmaps remain the engineering authority.
