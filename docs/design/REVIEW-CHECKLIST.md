# Design review checklist

**Status:** Approved guidelines, 30 December 2026. They guide the projects in this ecosystem and are not mandatory for third-party developers. Approval is not a release commitment or a claim that the described components exist. Anything still called a candidate or proposed remains open. Jupiter Mission's tools stay independent, customisable and useful with other visual styles.

See the [design documentation index](README.md).

Every new first-party screen or reusable control should have a concise spec and evidence. Test the actual build, not just a visual mockup.

### Acceptance matrix

| Check | Evidence to collect |
|---|---|
| Correct task | End-to-end user scenario and actual outcome |
| Keyboard | All essential actions, pop-up HUD keys listed in a separate help view, focus order/return, escape, input mode, conflict checks |
| Mouse / touchpad | Hit areas, hover, scroll, click outside, drag only where relevant |
| TUI resize | Representative 60x20, 80x24, 120x40 cells and the declared minimum; graceful overflow |
| Native scale | 100%, 125%, 150%, 200% logical scaling; additional fractional settings where supported |
| Display | Small laptop, wide display, virtual second output, physical multi-monitor when available; unplug/wake |
| Accessibility | Contrast pairs, all state labels without colour, selected rows clear in a one-colour theme, reduced motion, keyboard-only, actual screen reader where supported |
| Localisation | Long names, CJK, combining accents, emoji, Unicode width, long paths, safe diagnostic escaping |
| Data states | Zero, boundary, stale, unavailable, empty, disconnected, slow provider, error and recovery |
| Performance | Record environment, cold/warm open latency, idle CPU, RSS, update cadence and close behaviour; compare to baseline |
| Safety | No implicit publish/push/delete/privilege; no sensitive values in screenshots or logs |
| Visual regression | Deterministic fixtures, reference screenshots and meaningful differences; real display verification |
| Fallback | Plain CLI/text, no layer-shell or graphics extension, existing session remains available |
| Display effects (if proposed) | Clear mode and effects-off baseline, same readability/input, measured redraw and resource cost; no effects on trusted security surfaces |
| Barless session (if proposed) | Essential actions discoverable, notification and critical warning delivery with HUD closed and Do Not Disturb enabled, durable confirmation route, recovery from text console |
| Connected instruments (if proposed) | Real provider identity and state, explicit permissions, disconnected fallback, no inferred process survival or private data disclosure |

Use representative laptop hardware for daily-use checks, not as the only supported hardware. Existing roadmap evidence is not replaced by a screenshot. Record version, commit, compositor, hardware/VM, scaling and known untested cases. Keep performance targets provisional until measurements exist; hidden HUDs should not maintain rendering-only activity.

### Design PR rubric

- [ ] Purpose and primary task defined.
- [ ] Existing design/brand contracts read; competing design choices explicitly resolved.
- [ ] Original visual treatment, no copied distinctive UI or unlicensed assets.
- [ ] Correct surface: CLI, TUI, HUD, native window, desktop or web.
- [ ] Semantic tokens and state model used; no hardcoded palette assumptions without reason.
- [ ] Focus, scale, fallback, errors, unavailable values, cancellation and help verified.
- [ ] Screenshot or fixture paired with actual test results; fictional data labelled.
- [ ] Resources and visual regressions checked; no unrelated feature expansion.
- [ ] New dependencies and irreversible actions separately approved.
- [ ] Documentation and roadmap precisely distinguish proposed, built and verified.
- [ ] Independent reviewer approves exact commit; owner authorises merge.

Respect established local checks and disabled CI where applicable. Do not enable GitHub Actions or publish anything as part of a design review without approval.
