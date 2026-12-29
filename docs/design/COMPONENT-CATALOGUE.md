# Component catalogue

**Status:** Proposed first-party design profile, pending review. This is not a product release commitment or a claim that the described components exist. Jupiter Mission's tools remain independent, customisable and useful with other visual styles.

See the [design documentation index](README.md).

The goal is a real component library, not a list of widgets promised for a single release.

| Family | Components | Ownership / stage |
|---|---|---|
| Foundations | Text, lists, inputs, buttons, switches, sliders, key hints, panels | Gristle gallery (existing foundations); Rumble native counterparts as justified |
| Navigation | command palette, tabs, breadcrumbs, inspectors, selection and search | Gristle and Rumble, after reliable focus/input |
| Telemetry | meter, segmented bar, numeric tile, status row, progress, sparkline, time-series plot | Existing Rumble meter/HUD is a reference; extend after actual clients require it |
| Data | tables, sortable rows, log viewer, tree, filter, timeline | Domino and other clients drive reusable controls |
| Spatial | node, connector, viewport, map, radial/orbital view, radar-style plot, wireframe | Rumble future scene/canvas work; Starfield owns layout policy and graph meaning |
| Media | image picker, pixel/ASCII artwork, waveform, spectrum, optional visualiser | Existing picker where applicable; new work bounded by actual data sources |
| Feedback | tooltips, messages, confirmations, loading, errors, alerts | Shared semantics; surface-specific rendering |
| System | system HUD, network/audio/power controls, launchers | Tenrin owns policy and providers; Jupiter Mission renders reusable components |
| Website | command links, article navigation, project chooser, accessible visual art | Phospher retains separate web rendering and publishing workflow |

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
