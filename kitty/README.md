# kitty

[kitty](https://sw.kovidgoyal.net/kitty/) is a fast, GPU-accelerated terminal
emulator.

## Features

- GPU-accelerated rendering with truecolor support
- Custom keybindings for splits, tabs, and window management (see below)
- Dark theme by default, light theme available
- OSC52 clipboard integration (works over SSH, Wayland, and X11)
- Background opacity and hidden window decorations

## Fonts

The config uses **FiraCode Nerd Font Mono**. Install it from
[Nerd Fonts](https://www.nerdfonts.com/) (the `FiraCode` patched variant) or
from your distribution's package manager, otherwise icons and symbols will
render incorrectly.

## Contents

| File               | Purpose                              |
| ------------------ | ------------------------------------ |
| `kitty.conf`       | Main config (fonts, keymaps, layout) |
| `theme.dark.conf`  | Dark color scheme (default)          |
| `theme.light.conf` | Light color scheme                   |
| `icons/`           | Icon set for the desktop entry       |
| `kitty.desktop`    | Optional `.desktop` file             |

## Install

Install the latest kitty release from the official upstream installer:

```bash
curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
```

On Linux, the installer places kitty in `~/.local/kitty.app`. This repository's
zsh configuration adds its `bin` directory to `PATH`. For desktop launchers,
follow kitty's [desktop integration instructions](https://sw.kovidgoyal.net/kitty/binary/#desktop-integration-on-linux).

The config lives at `~/.config/kitty/kitty.conf`. This repo is symlinked there
by `install.sh` (see the root `README.md`).

As an alternative, kitty can be installed from a distribution package. For
example, on Fedora:

```bash
sudo dnf install kitty
```

## Theme

The dark theme is included by default via `include ./theme.dark.conf`. To use
the light theme instead, change the `include` line at the top of `kitty.conf`
to `include ./theme.light.conf`.

## Keybindings

| Keybinding            | Action                      |
| --------------------- | --------------------------- |
| Ctrl+Shift+T          | New tab (current directory) |
| Ctrl+Shift+/          | Split window left/right     |
| Ctrl+Shift+.          | Split window top/bottom     |
| Ctrl+Shift+H/J/K/L    | Move between windows        |
| Ctrl+Shift+Arrow keys | Resize window               |
| Ctrl+Shift+N / P      | Next / previous tab         |
| Ctrl+Shift+Z          | Toggle stack layout         |
| Ctrl+Shift+F          | Toggle fullscreen           |
| Ctrl+Shift+,          | Set tab title               |

## Desktop entry

`kitty.desktop` is provided for desktop environments that need an application
launcher entry. Copy it to `~/.local/share/applications/` if needed:

```bash
cp kitty.desktop ~/.local/share/applications/
```

Adjust `Exec=` and `Icon=` to match your installation if necessary.
