# kitty

[kitty](https://sw.kovidgoyal.net/kitty/) is a fast, GPU-accelerated terminal
emulator.

## Contents

| File               | Purpose                                   |
| ------------------ | ----------------------------------------- |
| `kitty.conf`       | Main config (fonts, keymaps, layout)      |
| `theme.dark.conf`  | Dark color scheme (default)               |
| `theme.light.conf` | Light color scheme                        |
| `icons/`           | Icon set for the desktop entry            |
| `kitty.desktop`    | Optional `.desktop` file (see below)      |

## Install

On Fedora:

```bash
sudo dnf install kitty
```

The config lives at `~/.config/kitty/kitty.conf`. This repo is symlinked there
by `install.sh` (see the root `README.md`).

## Theme

The dark theme is included by default via `include ./theme.dark.conf`. To use
the light theme instead, change the `include` line at the top of `kitty.conf`
to `include ./theme.light.conf`.

## Desktop entry

`kitty.desktop` is provided for desktop environments that need an application
launcher entry. Copy it to `~/.local/share/applications/` if needed:

```bash
cp kitty.desktop ~/.local/share/applications/
```

Adjust `Exec=` and `Icon=` to match your installation if necessary.
