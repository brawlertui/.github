<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="../assets/identity/jupiter-mission-lockup-dark.svg">
    <img src="../assets/identity/jupiter-mission-lockup-light.svg" alt="Jupiter Mission" width="560">
  </picture>
</p>

# Jupiter Mission

Open-source tools for making things. Useful on their own, better together.

Jupiter Mission is the umbrella organisation for independent Rust libraries and software. Each product has its own job. Use one, or combine them.

Brawler is a modular Rust toolkit for building terminal user interfaces, interactive applications and graphics. Developed by Jupiter Mission. It comprises Bruiser, Brawl, Rumble and Blutto. Those libraries keep their own names.

### Build

| Project | What it is | Status |
| --- | --- | --- |
| **Blutto** | A framework for command-line tools | Planned |
| [**Bruiser**](https://github.com/jupitermission/bruiser) | Independent immediate-mode terminal UI core | Phase 2 complete, unreleased |
| [**Brawl**](https://github.com/jupitermission/brawl) | Widgets, components and themes built on Bruiser | Phase 1 complete, unreleased |
| [**Rumble**](https://github.com/jupitermission/rumble) | A pixel graphics toolkit for Wayland, with a standalone HUD runner | Early code |

### Work

| Project | What it is | Status |
| --- | --- | --- |
| **Ruckus** | A Wayland terminal emulator | Early code |
| [**MoonPie**](https://crates.io/crates/moonpie-de) | A terminal-centred Wayland desktop environment | Experimental alpha, on crates.io |

Each product is meant to be useful on its own. Combining them is optional. MoonPie and Ruckus are independent projects under Jupiter Mission, separate from Brawler. MoonPie keeps its own identity.

Domino, a dashboard for projects and Git status, and Strider, for sessions and workspaces, are paused.

[Gristle](https://github.com/jupitermission/gristle) is retired. Rumble still uses it until a reviewed migration replaces that dependency. Arch Linux is the development platform.

MoonPie is the first release: [moonpie-de 0.0.2-alpha.1](https://crates.io/crates/moonpie-de). It runs as a window inside an existing Wayland desktop. Its repository is not public yet. Nothing else has been released.
