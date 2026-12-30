# AGENTS.md

GitHub is the engineering source of truth for this repository.

This repository is the Jupiter Mission organisation front page. It is not a product repository, and it has no `ROADMAP.md`.

## This repository

- The public page is [`profile/README.md`](profile/README.md).
- Keep the tagline: **Open-source tools for making things. Useful on their own, better together.**
- Keep the existing visual identity in [`assets/identity/`](assets/identity/).
- Describe Jupiter Mission as the umbrella organisation for independent Rust libraries and software.
- Keep the Build and Work groups, and honest product statuses.
- Link only publicly accessible repositories. Do not add broken links to private ones.
- Keep Blutto marked as planned until a repository exists.
- Jupiter Mission is library-first. Bruiser owns the independent immediate-mode TUI core; Brawl is planned higher-level widgets and themes. These libraries own their APIs and must not take a direct or transitive dependency on another terminal UI framework. No API compatibility requirement.
- Brawler is the modular Rust toolkit comprising Bruiser, Brawl, Rumble and Blutto. Those libraries keep their own names. Do not introduce a separate Brawler crate. Keep internal architectural references out of public-facing documentation.
- Starfield and Ruckus are independent projects in this organisation, separate from Brawler. Starfield keeps its own identity and repository, with no required library dependency on it. Ruckus and Rumble evolve in response to real requirements.
- Gristle is retired, Domino and Strider are paused, and Tenrin is a frozen external legacy adopter, not a requirement. Keep current Gristle consumers working until a reviewed migration replaces them.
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
