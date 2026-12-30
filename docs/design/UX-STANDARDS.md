# UX standards

**Status:** Approved guidelines, 30 December 2026. They guide the projects in this ecosystem and are not mandatory for third-party developers. Approval is not a release commitment or a claim that the described components exist. Anything still called a candidate or proposed remains open. Jupiter Mission's tools stay independent, customisable and useful with other visual styles.

See the [design documentation index](README.md).

### 4.1 Choose the right surface

| Surface | Task duration / intent | Behaviour |
|---|---|---|
| CLI | One operation, automation, scripting | Plain useful output; stable documented JSON where needed; stdout data and stderr diagnostics; truthful exit status |
| TUI | Sustained reading, editing and browsing | Full keyboard navigation, explicit actions, resize-aware layout, safe exit and terminal restoration |
| HUD | A glance or brief action | Open quickly, concise information, dismiss easily, no chronic polling when hidden |
| Panel / native GUI | Persistent visual work, rich text or graphics | Pixel layout, keyboard and pointer, responsive scaling, accessible semantics |
| Workspace | Coordinating multiple tasks | Real windows/session state, spatial overview and ordinary focused work |
| Notification | Important event or action needing attention | Deliver independently of any open HUD; respect interruption preferences for routine events and provide a safe route for critical warnings and confirmations |
| Web | Reading and public documentation | Semantic HTML, clear links, mobile/desktop support, readable without scripted decoration |

Prefer a single validated operation model with multiple presentation surfaces when there is real shared behaviour. A HUD must not own system metric collection; it consumes a data provider. A CLI must not require a compositor, a TUI must not require Ruckus, and a terminal app must not require a particular desktop.

For barless adopters, do not recreate every former bar widget. Use an existing CLI, TUI or HUD route where it meets the task; add an interface only for a real gap. A drop-down terminal console is a potential quick route to the shell and ordinary TUIs, not a replacement shell or a requirement on a TUI application. Keep independent launch and text-console recovery. Discoverable keyboard routes for system controls and accessibility remain necessary even when the bar is absent.

### 4.2 Keyboard model

| Intent | Recommended convention |
|---|---|
| Move within a list/menu | Arrow keys; optional documented Vi-style aliases when not editing text |
| Move among controls | Tab / Shift+Tab or explicit scope navigation |
| Activate | Enter; Space for toggles where appropriate |
| Dismiss | Escape; same opener shortcut for transient overlays where supported |
| Search | / in a non-editing TUI or a clearly documented search command |
| Help | ? opens a separate help view; use only where it cannot interfere with text entry |
| Quit | Explicit documented action; Ctrl+C for an interruptible CLI, not an implicit destructive operation |
| Commands | Searchable action list with the actual effective shortcut |

These are candidate defaults, not permission to change existing shortcuts. Confirm the owning application's conventions, compositor bindings, terminal protocols and editor conflicts. For modes, indicate mode visibly and provide a predictable return path. Don't bind navigation letters while a text field has focus. Never steal normal application typing for workspace navigation.

Pop-up HUDs do not show key hints. List their keys in a separate help view that is easy to find, such as from the command list or a documented help shortcut. Full applications may keep a short key-hint strip for unfamiliar operations, and should hide it when the task is obvious. Essential controls must always be discoverable.

### 4.3 HUD contract

A HUD is a transient, contextual surface, not another permanent bar.

- **Open:** assign a configurable shortcut and optional command-palette entry; don't interrupt normal typing unexpectedly.
- **Placement:** top right by default, and always configurable. Respect monitor, scale, available area and compositor. Where the desktop decides the position, say so rather than promise one.
- **Focus:** focus interactive HUDs only when needed; passive telemetry must not capture input. On dismissal, request focus return where supported and verify what the compositor actually does.
- **Dismiss:** Escape, the opener shortcut and outside click where supported; outside clicks must not accidentally trigger destructive controls.
- **Fallback:** ordinary native window or useful CLI/TUI output if layer-shell is unavailable; don't claim equivalent keyboard/positioning without testing.
- **Lifecycle:** no unbounded subscriptions or busy loop when hidden. Cancel work, release resources, handle stale responses.
- **Content:** first show the 3–6 most relevant facts or actions, units, state and timestamps as needed. Expand to sustained detail rather than growing one crowded HUD.
- **Safety:** no interactive operation may silently escalate privileges, delete data, publish, push, install packages or change security settings.

Existing adopter shortcuts are not changed by this profile; inspect each product’s documented bindings before proposing a change.

### 4.4 State and feedback

Every component spec must account for default, focused, selected, hovered (where supported), pressed, disabled, read-only, busy, empty, error, unavailable and stale as applicable. Focus and selection are distinct. Disabled actions still explain how to become available when useful.

| State | Required representation |
|---|---|
| Fresh | value, unit and useful timestamp/age |
| Stale | last known value, age, explicit “Stale” |
| Unavailable | “Unavailable” or “—” with explanation; no zero substitute |
| Loading | explicit loading message; prevent duplicate actions |
| Error | clear what failed, cause if known, safe next action |
| Empty | what is absent and how to proceed, not filler |
| Success | confirmed outcome; no success animation before verification |
| Pending | distinguish local selection, queued work and committed state |

Errors and logs should be terminal-safe; never expose credentials, sensitive file contents or precise personal metadata by default. Confirm destructive operations using the exact target and impact, with a safe default and escape route. Avoid “Are you sure?” without context; never simulate progress or certainty.

### 4.5 Accessibility, ergonomics and reliability

- Keyboard-only complete task; no focus traps. Provide visible focus, consistent navigation order and an accessible fallback when the graphical stack is incomplete.
- Native apps: validate screen reader semantics and announcements where supported; a CLI fallback is helpful but not equivalent to complete native accessibility.
- TUI: do not assume Unicode symbols, colour, mouse reporting, graphics extensions or a specific terminal; allow plain-text/ASCII fallbacks where sensible.
- Test real fonts, resizing, scaling and multi-output placement; don't rely solely on a static reference.
- Avoid dense paragraphs in HUDs. Use short labels, meaningful headings, sufficient spacing and user-controlled text size.
- Use actual data, explicit age and units. Charts have a text summary; maps have a navigable list.
- Motion off must preserve state and interaction. Avoid flashing; don't use a blinking control as the sole focus or warning indicator.
- Protect privacy and permissions. Keep optional AI optional; essential work offline and without AI when it is not intrinsically a network task.

### 4.6 Context and notifications

- Focused work should remain uncluttered. An overview, inspector or sustained monitoring workspace is an explicit choice, not a permanent layer behind every application.
- A terminal-aware directory, project or session inspector observes documented and authorised state. Show unknown when the provider cannot resolve it; never infer unsaved editor state from Git.
- A workspace overview should show configured relationships and actual status, not decorative connections. Moving between views must not imply a restart, process persistence or guaranteed embedding.
- Routine notifications respect Do Not Disturb. System-critical warnings must have a tested timely delivery route even with a bar absent, Do Not Disturb enabled and HUD closed. Do not silently suppress critical events or make essential confirmations depend on a fleeting popup; keep an accessible history or durable action route, with safe handling of expiry and cancellation. Critical events must stay visible when they happen and recoverable afterwards. Each adopter decides how its quiet mode treats routine messages, including whether hidden ones are kept; these guidelines do not change Tenrin's current quiet mode. Criticality is a documented policy, not a way for arbitrary apps to bypass user preferences.
- Secure lock and authentication remain separate trusted mechanisms. Never replace them with ordinary terminal or graphical overlays.
