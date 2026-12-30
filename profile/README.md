<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../assets/identity/jupiter-mission-lockup-dark.svg">
    <img src="../assets/identity/jupiter-mission-lockup-light.svg" alt="Jupiter Mission" width="560">
  </picture>
</p>

# Jupiter Mission

Open-source tools for making things. Useful on their own, better together.

Jupiter Mission is an independent, library-first Rust ecosystem, with tools and desktop software alongside the libraries. Each product has its own job. Use one, or combine them. A command-line tool, a terminal app and a desktop app can share behaviour without sharing a look. Bruiser, Brawl, Rumble and Blutto together form Brawler. Those libraries keep their own names.

### Build

| Project | What it is | Status |
| --- | --- | --- |
| **Blutto** | A framework for command-line tools | Planned |
| [**Bruiser**](https://github.com/jupitermission/bruiser) | Independent immediate-mode terminal UI core | Phase 1, unreleased |
| **Brawl** | Widgets, components and themes built on Bruiser | Planned |
| [**Rumble**](https://github.com/jupitermission/rumble) | A native graphical interface toolkit for Wayland, with a standalone HUD runner | Early code |

### Work

| Project | What it is | Status |
| --- | --- | --- |
| **Ruckus** | A Wayland terminal emulator | Early code |
| **Starfield** | A terminal-centred Wayland desktop environment | Early development, source not public yet |
| **Domino** | A dashboard for projects and Git status | Paused |
| **Strider** | Session and workspace management | Paused |

Each product is meant to be useful on its own. Combining them is optional. Ratatui is an architectural reference for Bruiser and Brawl, not a dependency; the libraries own their API and implementation. Starfield consumes independently useful tools and retains its own identity.

[Gristle](https://github.com/jupitermission/gristle) is frozen legacy work. Rumble still uses it until a reviewed migration replaces that dependency. Ruckus and Rumble evolve in response to real needs. Tenrin Linux is a legacy adopter, not a requirement.

The organisation also keeps [preservation forks](https://github.com/jupitermission/.github/blob/main/docs/ADOPTION-REGISTER.md) of eight open-source projects by other people. They keep their original authors, history and licences, and are not Jupiter Mission products.

There's nothing to download yet.
