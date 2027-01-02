# Component catalogue

**Status:** Approved guidelines, 30 December 2026. They guide the projects in this ecosystem and are not mandatory for third-party developers. Approval is not a release commitment or a claim that the described components exist. Anything still called a candidate or proposed remains open. BrawlerTUI's tools stay independent, customisable and useful with other visual styles.

See the [design documentation index](README.md).

The goal is a real component library, not a list of widgets promised for a single release.

| Family | Components | Ownership / stage |
|---|---|---|
| Foundations | Text, lists, inputs, buttons, switches, sliders, key hints, panels | Text, lists and panels are in Brawl, on Bruiser; the rest are planned there. Rumble native counterparts as justified. The retired Gristle gallery is the existing reference |
| Navigation | command palette, help view, tabs, breadcrumbs, inspectors, selection and search | Brawl and Rumble, after reliable focus/input |
| Telemetry | meter, segmented bar, numeric tile, status row, progress, sparkline, time-series plot, radial gauge, histogram | Brawl has a gauge, a progress bar and a time-series chart. Existing Rumble meter/HUD is a reference; extend after actual clients require it |
| Data | tables, sortable rows, log viewer, tree, filter, timeline | Domino and other clients drive reusable controls |
| Spatial | node, connector, viewport, map, radial/orbital view, radar-style plot, wireframe, topology, treemap | Character-based drawing on Bruiser where useful; Rumble future native scene/canvas work; adopting workspaces own layout policy and graph meaning |
| Media | image picker, pixel/ASCII artwork, waveform, spectrum, spectrogram, optional visualiser | Existing picker where applicable; new work bounded by actual data sources |
| Feedback | tooltips, messages, confirmations, loading, errors, alerts | Shared semantics; surface-specific rendering |
| System | system HUD, network/audio/power controls, launchers | The distribution or adopter owns policy and providers; BrawlerTUI renders reusable components |
| Website | command links, article navigation, project chooser, accessible visual art | Separate web products own rendering and publishing workflow |

### Candidate application families

These are examples of tasks, not commitments to new binaries or repositories. Evaluate existing tools first. Stable CLI and data providers can support more than one surface; add shared controls when a real application needs them.

| Task | Example presentation |
|---|---|
| Connectivity | Wi-Fi, wired/VPN connections and Bluetooth discovery, pairing and device status; terminal list plus CLI fallback |
| Audio and display | Per-stream mixer, output/input selection, brightness, display settings and media control; TUI for sustained work, HUD for quick adjustments |
| System essentials | Notifications, clock/calendar, power, drives, clipboard and diagnostics; on-demand access and independent critical warnings |
| Development | Project/Git inspector, build logs and session overview with read-only data initially |
| Creative and analytical | Media browsing, pixel/vector drawing, system or audio waveforms, network topology and scientific plots; explicit real data or labelled fictional fixtures |

Adopters own their system policy and providers; shared UI capabilities can live in BrawlerTUI when justified. Preserve current Linux backends and do not change package or service dependencies simply to match a visual reference.

### Component spec template (copy into a product repo when implementing)

```md
# Component name
Status: proposed | implemented | verified
Owner / consuming product:
User task and why this surface:
Data contract (type, units, freshness, unavailable state):
Public API and supported renderers:
Layout: minimum size, expansion, overflow, alignment
Tokens: foreground, background, border, focus, selection, status
Keyboard / pointer / accessibility semantics:
States: default, focused, selected, loading, empty, error, stale, unavailable
Actions: permissions, confirmation, cancellation, undo/recovery
Lifecycle: updates, sampling, hidden state, release
Examples: real and deterministic fixture, text fallback
Checks: unit, input, resize/scaling, contrast, screenshot, real task
Limitations and unresolved decisions:
```

First fixtures should have meaningful data: meter at 0%, ordinary percentage, 100%, out-of-range input, stale, missing, narrow layout and large text. Use deterministic simulated fixtures in documentation; explicitly label them as simulated. Do not make fake readings part of production UI.
