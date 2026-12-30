# AGENTS.md

GitHub is the engineering source of truth for this repository.

This repository is the Jupiter Mission organisation front page. It is not a product repository, and it has no `ROADMAP.md`.

## This repository

- The public page is [`profile/README.md`](profile/README.md).
- Keep the tagline: **Open-source tools for making things. Useful on their own, better together.**
- Keep the existing visual identity in [`assets/identity/`](assets/identity/).
- Describe Jupiter Mission as an independent, library-first Rust ecosystem, with tools and desktop software alongside the libraries.
- Keep the Build and Work groups, and honest product statuses.
- Link only publicly accessible repositories. Do not add broken links to private ones.
- Keep Blutto marked as planned until a repository exists.
- Jupiter Mission is library-first. Bruiser owns the independent immediate-mode TUI core; Brawl is planned higher-level widgets and themes. Ratatui is a reference, never a direct or transitive dependency of these libraries. No API compatibility requirement.
- Brawler is the collective identity of Bruiser, Brawl, Rumble and Blutto. Those libraries keep their own names. Do not introduce a separate Brawler crate.
- Starfield is the desktop project in this organisation; retain independent identity and repository, with no required library dependency on it. Starfield remains architecturally independent of Brawler. Ruckus and Rumble evolve in response to real requirements.
- Gristle is frozen legacy code, Domino and Strider are paused, and Tenrin is a frozen external legacy adopter, not a requirement.
- Actively developed libraries and applications should be Rust-native. The [adoption register](docs/ADOPTION-REGISTER.md) sets the rules for preservation forks, and further acquisitions are paused.
- This repository is public.

## Rules

- Preserve approved product names, terminology, identity and scope.
- Distinguish implemented, verified, unverified and planned functionality.
- Never present a planned feature as working.
- Do not publish private handovers or retired strategic ideas as current direction.
- Protect experimental branches, uncommitted work and existing test evidence.
- Run documentation checks locally. Do not add or trigger GitHub Actions unless Finn asks.
- Obtain Finn's explicit approval before merging, changing visibility, or expanding scope.
