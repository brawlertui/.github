# Creative direction

**Status:** Proposed first-party design profile, pending review. This is not a product release commitment or a claim that the described components exist. Jupiter Mission's tools remain independent, customisable and useful with other visual styles.

See the [design documentation index](README.md).

This is a shared direction for the ecosystem, **including Tenrin itself**, not merely a theme for individual applications. The design direction draws on the industrial computer screens of *Alien*, the analytical displays of *Blade Runner*, the vector instrumentation of *Star Wars*, and the practical terminal interfaces enabled by Ratatui. The desired result is original Rust software that feels like an instrument: responsive, precise, atmospheric, purposeful and keyboard-first.

Take inspiration from design principles, not from exact movie screens, trademarks, fictional interfaces, characters, layouts, artwork, logos or sounds. Do not recreate a particular film prop or another product's interface. Develop a recognisable original vocabulary.

| Influence | Transferable principle | Original application |
|---|---|---|
| Alien | Industrial utility, dense yet ordered instrumentation, monochrome phosphor | System diagnostics, compact status panels, terminal-first controls |
| Blade Runner | Analytical displays, careful framing, cinematic atmosphere | Image inspection, data exploration and media tools |
| Star Wars | Vector geometry, trajectories, cockpit-style instrumentation | Orbital charts, spatial navigation, constellation maps |
| Ratatui | Practical terminal layout, modular widgets, keyboard interaction | Reusable Gristle controls, dashboards, inspectors and CLI companions |

### What matters most

1. **Design first.** A strong design is structure, typography, hierarchy, interaction and clarity, not a collection of colour schemes.
2. **Keyboard first, not keyboard only.** Every essential action is reachable without a pointer; mouse and touchpad are welcome.
3. **Terminal centred.** CLI and TUI are first-class, not lesser alternatives. Native UI serves tasks where pixels, visualisation or rich interaction genuinely help.
4. **HUDs on demand.** Status and quick actions appear when useful and disappear when finished. A bar or persistent panel is optional and justified by a task.
5. **Instrument, not decoration.** Every meter, graph, line, alert and label must convey something meaningful. Decorative artwork belongs in deliberate artwork surfaces, not in the way of work.
6. **Truthful state.** A connection, meter, progress indicator, process, agent or repository status reflects measured or explicitly declared state. Unknown is not zero; disconnected is not failed; pending is not complete.
7. **Independent products, coherent family.** Jupiter Mission libraries remain independently useful and customisable. Tenrin and Starfield adopt a coherent visual and interaction language; they do not mandate the same look in all third-party apps.
8. **Rust-first and practical.** Keep proven foundations (Linux, Wayland, Ratatui, established upstream crates) where appropriate. Reusable first-party capabilities belong in Jupiter Mission. Adopt them only after working evidence, not a promise of future compatibility.

### Themes are subordinate to the design

Design direction: existing themes may stay or go; **the design is what matters**. Do not treat preservation of the number of themes as a permanent product requirement. A small number of excellent palettes is preferable to many inconsistent ones. The design should work in one colour, with no glow or wallpaper.

This is direction to evaluate the theme strategy, not permission to remove installed themes, change user settings or rewrite the current engine today. First audit the existing theme system, prove the new interface language against a representative palette, then decide which palettes or compatibility paths earn their place. Retire themes only through an explicit owner-approved migration with recovery. Until that happens, keep existing working configurations safe.

## Product boundaries

Jupiter Mission is an independent Rust ecosystem. This profile is for original instrumentation-style interfaces: coherent first-party examples, not mandatory styling for downstream users. Tenrin Linux is an independent adopter, not a requirement or a Jupiter Mission product. Starfield DE is a proposed separate Arch Linux spatial desktop; reusable first-party components it needs belong in Jupiter Mission. Phospher is an independent terminal-inspired publishing tool. Neither is required by the toolkit.

Tenrin should apply the same design language across CLI/TUI/HUD and native system surfaces, not merely theme individual widgets. Respect product-specific identity, existing user configurations and working system services until separately reviewed replacements are ready. Theme retention is not a permanent design constraint, but removal or migration requires an explicit decision and safe recovery.

## Project responsibilities

- Gristle: terminal widgets, layout, input, themes and custom drawing on Ratatui.
- Rumble: native pixel layout, windows, panels and HUDs. Shared Gristle pages remain optional; native layouts are not required to use a terminal grid.
- Ruckus: terminal emulation, typography, keyboard, shell and editor compatibility.
- Domino: project and Git status presentation, with truthful and read-only initial inspection.
- Strider: session discovery and workspace management, according to verified provider capabilities.
- Blutto: planned CLI infrastructure.
- Adopters own their data providers, security policy, application-specific layout and orchestration.

See the [component catalogue](COMPONENT-CATALOGUE.md) for proposed ownership and maturity boundaries. Existing project roadmaps remain the engineering authority.
