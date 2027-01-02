# BrawlerTUI

![BrawlerTUI — Your work. Your look. Frater Arcade, our tortoise mascot.](../assets/branding/previews/brawlertui-profile-banner.png)

BrawlerTUI is a terminal-focused ecosystem in Rust: a toolkit of four libraries with one crate to start from, and companion applications that work without it. Use one, or combine them.

It is for colourful, expressive terminal interfaces that you can make your own. No look is imposed.

Frater the turtle is our mascot, drawn in the style of 1992 arcade pixel art. His motto is *Festina lente*: make haste slowly.

[Branding guide](../docs/design/MASCOT.md) · [Frater artwork and assets](../assets/branding/README.md)

### Start here

Build your first terminal app from [**brawlertui/brawlertui**](https://github.com/brawlertui/brawlertui), the home of the main library, Bruiser and Brawl. With Git and Rust 1.85 or later:

```sh
git clone https://github.com/brawlertui/brawlertui
cd brawlertui
cargo run --locked -p brawlertui --example first_screen
```

Resize the terminal to see the panel fit. Press **q** or **Esc** to quit.

Then read the [first screen's source](https://github.com/brawlertui/brawlertui/blob/main/brawlertui/examples/first_screen.rs), and follow the [tutorial](https://github.com/brawlertui/brawlertui/blob/main/docs/tutorial.md) to add state, keyboard controls, themes and tests.

The `brawlertui` crate is not on crates.io yet, so for now it is used from that checkout. Bruiser and Brawl are published, and each can be used without it.

### The toolkit

For building terminal interfaces, interactive applications and graphics.

| Project | What it is | Status |
| --- | --- | --- |
| [**brawlertui**](https://github.com/brawlertui/brawlertui) | The main library: Bruiser and Brawl through one dependency | Working, not on crates.io yet |
| [**Bruiser**](https://github.com/brawlertui/brawlertui/tree/main/bruiser) | Independent immediate-mode terminal UI core | [0.1.1 on crates.io](https://crates.io/crates/brawlertui-bruiser) |
| [**Brawl**](https://github.com/brawlertui/brawlertui/tree/main/brawl) | Widgets, components and themes built on Bruiser | [0.1.1 on crates.io](https://crates.io/crates/brawlertui-brawl) |
| [**Rumble**](https://github.com/brawlertui/rumble) | A pixel graphics toolkit for Wayland, with a standalone HUD runner | Early code |
| **Blutto** | A framework for command-line tools | Planned |

### Companion applications

Separate projects. The toolkit does not need them, and they do not need the toolkit.

| Project | What it is | Status |
| --- | --- | --- |
| **Ruckus** | A Wayland terminal emulator | Early code |
| [**MoonPie**](https://crates.io/crates/moonpie-de) | A terminal-centred Wayland desktop environment | Experimental alpha, on crates.io |

Each product is meant to be useful on its own. Combining them is optional. MoonPie keeps its own identity.

Domino, a dashboard for projects and Git status, and Strider, for sessions and workspaces, are paused.

[Gristle](https://github.com/brawlertui/gristle) is retired. Rumble still uses it until a reviewed migration replaces that dependency. Arch Linux is the development platform.

Three packages have been released. [brawlertui-bruiser 0.1.1](https://crates.io/crates/brawlertui-bruiser) and [brawlertui-brawl 0.1.1](https://crates.io/crates/brawlertui-brawl) are the first libraries. [moonpie-de 0.0.2-alpha.1](https://crates.io/crates/moonpie-de) is an early MoonPie, which runs as a window inside an existing Wayland desktop. Later MoonPie releases will be called `brawlertui-moonpie`. Its repository is not public yet.
