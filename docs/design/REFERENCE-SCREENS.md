# Reference screens

**Status:** Approved guidelines, 30 December 2026. They guide the projects in this ecosystem and are not mandatory for third-party developers. Approval is not a release commitment or a claim that the described components exist. Anything still called a candidate or proposed remains open. Jupiter Mission's tools stay independent, customisable and useful with other visual styles.

See the [design documentation index](README.md).

### Reusable quick System HUD

```text
┌─ SYSTEM STATUS ───────────────────────┐
│ 14:32 local                           │
│ CPU       34%  ███░░░░░░░             │
│ Memory    62%  ██████░░░░             │
│ Battery   84%  Charging               │
│ Network   Wi-Fi connected             │
│ Temp      —    Unavailable            │
│ Updated 2s ago                        │
└───────────────────────────────────────┘
```

Wireframe only; sample values are fictional. The HUD's keys are listed in a separate help view, not on the HUD. No CPU/temp field should be added to an actual release without a verified provider. The system HUD should remain a glance; details such as disks and interfaces can be opened through a separate inspector. Remove decorative ornaments before shrinking the text.

### Domino — repository command centre

```text
┌─ REPOSITORIES ───────────────────────────────────────────┐
│ 6 tracked  3 clean  2 modified  1 unavailable              │
│ PROJECT          BRANCH           LOCAL      REMOTE       │
│ ▸ phospher       main             Modified   Ahead 1      │
│   tenrin-linux   main             Clean      Last checked │
│   gristle        feat/gallery     Modified   Unknown      │
│   rumble         main             Clean      Last checked │
│   ruckus         main             Clean      Last checked │
│   strider        —                Unavailable —           │
├─ DETAILS ────────────────────────────────────────────────┤
│ 1 changed file · 1 unpushed commit                       │
│ Remote state last refreshed 2m ago                       │
│ ↑↓ Navigate  Enter Inspect  / Search  R Refresh  Q Quit   │
└──────────────────────────────────────────────────────────┘
```

Illustrative states, not live Git facts. Separate staged, unstaged, untracked, ahead/behind, unknown remote, unsaved editor state and backup status. Not all providers can detect each; show unavailable as appropriate. Keep first release read-only.

### Terminal instrument — network inspection

```text
+-- NETWORK ---------------------------------------+
| Wireless: enabled     Connection: Home           |
| Signal: 75%           Updated: 2s ago             |
|                                                   |
| > Home                Connected        75%        |
|   Other network       Available        52%        |
|   Saved connection    Not in range      --        |
|                                                   |
| Up/Down Navigate  Enter Inspect  Esc Back          |
+---------------------------------------------------+
```

Illustrative data and layout, not a working application or a new requirement to replace the existing network service. Prefer explicit state and a text fallback; a quick connection check can use the existing System HUD, while a sustained task may use a TUI. A terminal may gain optional image or native graphical regions only through separately verified capabilities.

### Workspace overview — generic component specimen

```text
WORKSPACE OVERVIEW                PROJECT / CONNECTIONS
  [Project A]  [Project B]         [Editor] ─ [Build log]
     [Writing] [Monitoring]            │          │
                                       [Preview] [Git]
FOCUS / PROJECT
┌─ EDITOR ───────────────┬─ BUILD ───────────────────┐
│ Markdown article       │ $ phospher check         │
│                        │ Validation passed        │
├────────────────────────┼─ DOMINO ──────────────────┤
│ Reviewed site preview  │ main · 1 change         │
└────────────────────────┴───────────────────────────┘
```

The overview is for orientation, not for everyday typing. Adopters own workspace policy and choose what persists; the overview must not obscure normal application input. Display real connections only, and make them textual/navigable too. Use an explicit scope switch and never overlay graph lines on working text. Terminal embedding, typed event connections, native preview nodes and persistent sessions are future capabilities, subject to their own proofs. A saved layout does not imply that a process is still alive.

### Publishing inspector — generic component example

A terminal inspector or Rumble HUD may show validation outcomes, changed pages, privacy status and review identity, when a consuming publishing tool provides those facts. Do not bypass owner approval. A public website is for visitors reading content; its publishing tools and product identity remain separate.
