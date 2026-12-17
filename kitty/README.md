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

## Install

Install the latest kitty release from the official upstream installer:

```bash
curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
```

On Linux, the installer places kitty in `~/.local/kitty.app`. This repository's
zsh configuration adds its `bin` directory to `PATH`. Desktop environments such
as GNOME don't read that path or have the kitty icon theme, so `install.sh`
installs a desktop entry into `~/.local/share/applications/` with absolute
`Exec=` and `Icon=` paths (see kitty's [desktop integration
instructions](https://sw.kovidgoyal.net/kitty/binary/#desktop-integration-on-linux)).
To upgrade kitty, re-run the installer, or run `./update.sh` at the repo root,
which does the same.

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

When kitty is installed from the official installer, `install.sh` copies the
upstream `kitty.desktop` and `kitty-open.desktop` from
`~/.local/kitty.app/share/applications/` into `~/.local/share/applications/`
and rewrites `Exec=` and `Icon=` to absolute paths, since the GNOME session
neither resolves `kitty` on `PATH` nor ships the icon. The desktop files are
generated state, like the TPM and lazy.nvim plugin directories, and are not
tracked in this repository.
