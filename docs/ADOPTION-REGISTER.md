# Open-source adoption register

Baseline review: 30 December 2026. This register covers preservation forks, not released or supported Jupiter Mission products.

Jupiter Mission is an independent, general-purpose ecosystem. Anyone may use its components independently. Adoption is motivated by useful software, not by a requirement to use Tenrin or Starfield. No fork is a mandatory dependency of another project.

## Adoption principles

These principles are permanent and apply to every project in this register.

- All actively developed Jupiter Mission libraries and applications should be Rust-native.
- Non-Rust preservation forks retain their original source, history and licences.
- Useful non-Rust components may be selectively ported to Rust following technical and licensing review.
- Prefer safe Rust and permit established non-Rust dependencies where technically justified.
- Preserve original authorship, copyright notices, attribution and applicable licensing obligations.

Prise remains architecture research only. Plutonem is a candidate for Rust-native terminal graphics. Barva remains a preservation fork.

## Approved priorities

Approved on 30 December 2026. A priority sets the direction for a project. It does not mean that work has started, that the code has passed its checks, or that the project is supported.

| Project | Approved priority | What that means |
| --- | --- | --- |
| Prise | Architecture research | Study the design and record the findings. No code adoption or dependency is planned. |
| Plutonem | Reusable terminal graphics | Develop small drawing components that any terminal application could use. |
| Tmmpr | Standalone application revival | Bring it back as an application in its own right, useful without any other project. |
| RxTUI | Selective evaluation alongside Gristle | Compare individual ideas and components with Gristle. The two frameworks will not be merged. |
| Eqdraw, Emo-Audio, Comfy, Barva | Preservation fork | Keep the code, history and licences available. No development is planned. |

**Further acquisitions are paused.** No more projects will be forked or adopted until the pause is lifted.

**Gristle is now retired,** so the RxTUI comparison above and in the triage table is a past decision, not active work. Any evaluation or port needs its own use case, separate approval and the [adoption gates](#adoption-gates). Bruiser and Brawl must stay independent, so code that depends on another terminal UI framework cannot move into them.

## Verified inventory

GitHub repository and branch metadata confirm that all eight are public forks with the default-branch commit matching the original upstream default branch at the time of review. Licence files and selected manifests were inspected at the linked commit. This is not a complete history, dependency licence or security audit.

| Fork | Upstream | Upstream GitHub status | Baseline commit | Declared licence |
| --- | --- | --- | --- | --- |
| [prise](https://github.com/jupitermission/prise) | [rockorager/prise](https://github.com/rockorager/prise) | Archived | [0c2a92f](https://github.com/jupitermission/prise/commit/0c2a92f70990f49ac75049940d6b0766f847063c) | [MIT](https://github.com/jupitermission/prise/blob/0c2a92f70990f49ac75049940d6b0766f847063c/LICENSE) |
| [tmmpr](https://github.com/jupitermission/tmmpr) | [tanciaku/tmmpr](https://github.com/tanciaku/tmmpr) | Archived | [e528a16](https://github.com/jupitermission/tmmpr/commit/e528a160b65180efd95161be997b1aa31ceb0c4c) | [MIT](https://github.com/jupitermission/tmmpr/blob/e528a160b65180efd95161be997b1aa31ceb0c4c/LICENSE) |
| [rxtui](https://github.com/jupitermission/rxtui) | [superradcompany/rxtui](https://github.com/superradcompany/rxtui) | Archived | [ddd15be](https://github.com/jupitermission/rxtui/commit/ddd15bea46e464631125b61f6783a314ca231f1b) | [Apache-2.0](https://github.com/jupitermission/rxtui/blob/ddd15bea46e464631125b61f6783a314ca231f1b/LICENSE) |
| [plutonem](https://github.com/jupitermission/plutonem) | [Smart6502/plutonem](https://github.com/Smart6502/plutonem) | Archived | [5c0f426](https://github.com/jupitermission/plutonem/commit/5c0f426ac9c6573e7ebe1584d66909900b37b5f4) | [BSD-3-Clause](https://github.com/jupitermission/plutonem/blob/5c0f426ac9c6573e7ebe1584d66909900b37b5f4/LICENSE) |
| [eqdraw](https://github.com/jupitermission/eqdraw) | [Kitosium/eqdraw](https://github.com/Kitosium/eqdraw) | Not archived | [5e2f0b3](https://github.com/jupitermission/eqdraw/commit/5e2f0b3a94eb2e557f79e88c4b2d7db6605e8f8d) | [MIT](https://github.com/jupitermission/eqdraw/blob/5e2f0b3a94eb2e557f79e88c4b2d7db6605e8f8d/LICENSE) |
| [emo-audio](https://github.com/jupitermission/emo-audio) | [emotechlab/emo-audio](https://github.com/emotechlab/emo-audio) | Archived | [95e3f6b](https://github.com/jupitermission/emo-audio/commit/95e3f6b5ac6d3e8a476bd69bccaac993a7ee85f2) | [MIT / Apache-2.0](https://github.com/jupitermission/emo-audio/blob/95e3f6b5ac6d3e8a476bd69bccaac993a7ee85f2/LICENSE-MIT) |
| [comfy](https://github.com/jupitermission/comfy) | [darthdeus/comfy](https://github.com/darthdeus/comfy) | Not archived | [31aa6ef](https://github.com/jupitermission/comfy/commit/31aa6efce135ec3d8feeb8b1b2483f2c0e915d12) | [MIT OR Apache-2.0](https://github.com/jupitermission/comfy/blob/31aa6efce135ec3d8feeb8b1b2483f2c0e915d12/LICENSE-MIT) |
| [barva](https://github.com/jupitermission/barva) | [Kharacternyk/barva](https://github.com/Kharacternyk/barva) | Archived | [290b62d](https://github.com/jupitermission/barva/commit/290b62db2fd0c84358d7d21bfb2d4addbc43c237) | [GPLv3+ (setup.py; GPLv3 license file)](https://github.com/jupitermission/barva/blob/290b62db2fd0c84358d7d21bfb2d4addbc43c237/LICENSE) |

Comfy's README explicitly describes discontinuation, although GitHub currently reports the repository as not archived. Eqdraw's upstream is not archived and metadata reports a push on 30 December 2026; treat it as a potentially active upstream, not an abandoned project. RxTUI's manifest refers to microsandbox/rxtui; verify the canonical successor before making changes. No exhaustive successor search was completed. Preserve attribution, copyright, licence files and history; audit individual files, third-party assets and dependencies before copying or distributing. Dual-licence files for [Emo-Audio](https://github.com/jupitermission/emo-audio/blob/95e3f6b5ac6d3e8a476bd69bccaac993a7ee85f2/LICENSE-APACHE) and [Comfy](https://github.com/jupitermission/comfy/blob/31aa6efce135ec3d8feeb8b1b2483f2c0e915d12/LICENSE-APACHE) are present.

**Eqdraw attribution is unresolved.** Its MIT licence says "Copyright (c) 2025" and names no copyright holder. Its manifest credits "eqdraw contributors". Keep the notice exactly as it is and credit the upstream repository. Do not reuse its code elsewhere until the copyright holder is confirmed.

## Technical triage

The dispositions below follow the approved priorities. No development has started, and all eight repositories are still unmodified forks. Maintenance estimates and candidate components are initial assessments, not commitments.

| Project | Reviewed architecture and candidate components | Maintenance estimate / disposition | Required checks |
| --- | --- | --- | --- |
| Prise | Zig 0.15.2 minimum, pinned Ghostty/Vaxis/ZigLua/Zeit dependencies; server owns PTYs, client has surfaces, MessagePack RPC, replaceable Lua UI. `src/pty.zig`, `src/server.zig`, `src/rpc.zig`, `ARCHITECTURE.md`. | High. **Architecture research:** study session ownership, split/focus semantics, redraw and protocol design; not a required dependency. | Zig build/test in isolated environment; audit socket permissions, RPC bounds, PTY lifecycle and service installation scripts; no enable-service. |
| Tmmpr | Rust 2024, Ratatui 0.30, crossterm 0.29, serde, tempfile. Public graph module currently exports a generic unsigned-coordinate Node; geometry, persistence and viewport live in app state. `src/graph/`, `src/states/map/`. | Medium. **Standalone application revival:** keep it useful on its own; extract tested geometry/graph/viewport primitives only as justified. | Locked build/tests; validate coordinate overflow, clipping, malformed files, save/backup safety; no stable graph API claim. |
| RxTUI | Rust workspace framework and proc macros; crossterm, optional Tokio/futures, retained render tree, messages/topics, focus, layout, components. `rxtui/lib/component.rs`, `rxtui/lib/render_tree/tree.rs`. No root lockfile in baseline. | Medium–high. **Selective evaluation alongside Gristle:** compare rather than merge competing frameworks; consider optional independently usable components. | Verify canonical upstream, resolve/pin dependencies in scratch checkout, test macros, focus, Unicode/layout, terminal restoration and async cancellation. Preserve Apache notices. |
| Plutonem | C library with Braille pixel bitmap, RGB averaging, terminal rendering and extension examples. `src/pluto.h`, `src/render.c`, `src/window.c`. | Low–medium. **Reusable terminal graphics:** small Rust-native drawing primitives, usable independently. | Strict C compilation passed; runtime/tests outstanding. Resize uses unchecked ioctl and realloc results and dimension arithmetic; address allocation, bounds and terminal reset before exposing a safe API. |
| Eqdraw | Rust 2024 workspace; minimum Rust 1.88. Dependency-free math core, ANSI terminal backend and TUI crates. `crates/eqdraw-core/src/plot/`, `crates/eqdraw-core/src/lib.rs`. | Low–medium for using existing math core. **Preservation fork:** reference only; no development is planned. | Locked workspace tests; parser depth, numeric limits and plot sampling budgets, malformed files, terminal recovery; confirm active upstream rather than duplicate work. |
| Emo-Audio | Rust 2018, ndarray 0.15, rustfft 6.1; STFT, spectrogram, preemphasis and RMS/power actually exported; MFCCs listed as roadmap only. `src/stft.rs`, `src/metrics.rs`, `tests/equivalence.rs`. | Medium. **Preservation fork:** the DSP code could be reusable, but no work is planned. | No lockfile; audit deps; unit tests and reference comparisons (integration test invokes Python data generator); cover empty input (power divides by sample count), invalid transform parameters and numerical accuracy. |
| Comfy | Rust workspace with core, wgpu renderer, engine, demos. wgpu 0.19, winit 0.29, egui 0.26, numerous audio/graphics dependencies; rendering manifest explicitly enables X11. `comfy-core/Cargo.toml`, `comfy-wgpu/Cargo.toml`, `comfy/src/draw.rs`. | High. **Preservation fork:** reference for 2D drawing and animation; no engine revival is planned. | Locked workspace tests; assess dependency compatibility, native Wayland, GPU resources, bundled assets and fork-specific crates. |
| Barva | Python package 0.7, NumPy, PulseAudio ctypes source, pytest/Hypothesis test dependencies; legacy C branch mentioned in README. `barva/visualizers/pulse.py`, `barva/sources/pulseaudio.py`. | Medium. **Preservation fork:** keep separate under its GPL terms; no copying into permissive-only libraries without licence review. | All 20 Python source files parsed; no execution. All-terminal mode writes to accessible /dev/pts entries, keyboard mode writes a sysfs LED; PulseAudio failures/sink selection need review. Use scoped fake audio/terminal targets, reduced-motion option, no host-wide writes or flashing tests. |

## Baseline checks and limits

- GitHub default-branch tree listings and selected source files inspected; upstream archive flags checked directly.
- Plutonem: retrieved four C files and header at baseline; compiled each with GCC 14.2.0 `-Wall -Wextra -Werror -O3 -c`; archived objects with `ar rcs libpluto.a`. Passed. No examples or terminal runtime executed.
- Barva: Python 3.12.16 AST parsing of all 20 tracked Python files in isolated scratch directory passed. No imports, dependencies, package installation or runtime tests.
- Rust/Cargo, Zig, Gitleaks unavailable in review environment. Full repository checkout was unavailable (Git HTTPS certificate verification failed). No TLS bypass. No Rust or Zig builds/tests, full dependency advisory scan, secret scan, runtime compatibility or full file-by-file audit performed. Unknown is not pass.
- Inherited workflows exist in Prise, Tmmpr, Comfy and Emo-Audio. Since 30 December 2026, GitHub Actions is switched off in all eight forks, with their workflow files unchanged. Check that setting before future pushes; do not enable or trigger workflows without approval. No fork source, workflow, repository settings, package or release changed during this review.

## Outstanding verification

Rechecked on 30 December 2026: every fork's default branch still matches its upstream and the recorded baseline commit, and no workflow has run in any fork. Everything below is still to do. Until a check has passed, treat its result as unknown.

For all eight forks:

- [ ] Secret scan of the full history
- [ ] Licence check of dependencies, bundled assets and fonts
- [ ] Security advisory check of dependencies
- [ ] Search for a maintained successor
- [ ] Review of inherited workflows before any push

| Fork | Still to verify |
| --- | --- |
| Prise | Zig build and tests; socket permissions, message size limits and process handling |
| Tmmpr | Locked Rust build and tests; coordinate limits, malformed files and safe saving |
| RxTUI | Canonical upstream, because its manifest names a different repository; pinned dependencies, build and tests; terminal recovery |
| Plutonem | Runtime tests, memory bounds and terminal reset. Strict compilation of the C files has passed |
| Eqdraw | Copyright holder; locked Rust build and tests; parser and numeric limits. Upstream may be active |
| Emo-Audio | Rust build and tests with pinned dependencies; empty and invalid input; numerical accuracy |
| Comfy | Locked Rust build and tests; native Wayland support; bundled assets |
| Barva | Runtime tests with safe stand-ins for audio and terminals; writes to other terminals and the keyboard light. A syntax check has passed |

## Adoption gates

These gates apply before any code is adopted or any support is advertised, whatever a project's priority.

1. Confirm canonical upstream/retirement and existing maintained successors; prefer using maintained upstream libraries where appropriate.
2. Record immutable baseline, provenance and full licence inventory, including assets and dependencies; retain notices.
3. Use isolated checkout and appropriate toolchain; inspect build scripts before running. No installation, services, host changes, or CI without approval.
4. Run baseline format, lint, build, tests, advisory and secret checks; record failures without fixing unrelated code.
5. Propose a narrow independent use case and maintenance owner. Choose standalone maintenance, compatible component extraction, or reference-only.
6. Review a small PR before accepting or advertising support. Publish under a distinct available package identity if needed; do not imply control of upstream registries.

## Next steps

- Prise, Plutonem, Tmmpr and RxTUI: each piece of work needs its own scope and approval, and must pass the gates above.
- Eqdraw, Emo-Audio, Comfy and Barva: keep as they are. Reassess only when a concrete independent use case exists.
- New projects: none while acquisitions are paused.

This register does not change any product roadmap or start implementation.
