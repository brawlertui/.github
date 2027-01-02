# AGENTS.md

GitHub is the engineering source of truth for this repository.

This repository is the BrawlerTUI organisation front page. It is not a product repository, and it has no `ROADMAP.md`.

## This repository

- The public page is [`profile/README.md`](profile/README.md).
- Keep the tagline: **Your work. Your look.**
- The BrawlerTUI brand kit is in [`assets/branding/`](assets/branding/). Use the approved Arcade banner on the front page; future changes need Finn's design approval.
- Describe BrawlerTUI as a terminal-focused ecosystem, with a core toolkit of four libraries and independently usable companion applications.
- Send first-time visitors to [brawlertui/brawlertui](https://github.com/brawlertui/brawlertui), its `first_screen` example and its tutorial. It is the development home of `brawlertui`, Bruiser and Brawl.
- Keep the toolkit and companion groups, and honest product statuses. The focus is the toolkit, MoonPie and Ruckus.
- Link only publicly accessible repositories. Do not add broken links to private ones.
- Keep Blutto marked as planned until a repository exists.
- BrawlerTUI is library-first. Bruiser owns the independent immediate-mode TUI core; Brawl owns the higher-level widgets and themes built on it. These libraries own their APIs and must not take a direct or transitive dependency on another terminal UI framework. No API compatibility requirement.
- Bruiser, Brawl, Rumble and Blutto are the core toolkit, and keep their own names. Packages take the `brawlertui-` prefix; library and command names do not. The `brawlertui` crate is the optional main library: one entry point to Bruiser and Brawl, which both stay usable without it. It is unpublished; say so until a release is approved. Keep internal architectural references out of public-facing documentation.
- MoonPie and Ruckus are independent projects in this organisation, separate from the toolkit. MoonPie keeps its own identity and repository, with no required library dependency on it. Ruckus and Rumble evolve in response to real requirements.
- Gristle is retired, and Domino and Strider are paused. Keep current Gristle consumers working until a reviewed migration replaces them.
- BrawlerTUI develops its own libraries and applications in Rust. It does not collect forks of other projects.
- Do not add credits or lists of inspiration for projects that are not used. Always keep required licences, notices and genuine code provenance.
- This repository is public.
- Frater the turtle is the official mascot and logo of BrawlerTUI. Follow [`docs/design/MASCOT.md`](docs/design/MASCOT.md). Do not add, replace or publish his artwork without Finn's design approval.

## Rules

- Preserve approved product names, terminology, identity and scope.
- Distinguish implemented, verified, unverified and planned functionality.
- Never present a planned feature as working.
- Do not publish private handovers or retired strategic ideas as current direction.
- Protect experimental branches, uncommitted work and existing test evidence.
- Run documentation checks locally. Do not add or trigger GitHub Actions unless Finn asks.
- Obtain Finn's explicit approval before merging, changing visibility, or expanding scope.
