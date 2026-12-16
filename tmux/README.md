# tmux

Tmux is a terminal multiplexer, allowing you to switch easily between several
programs in one terminal, detach them and reattach them later.

## Installation

### Ubuntu/Debian

```bash
sudo apt install tmux
```

### Fedora

```bash
sudo dnf install tmux
```

### Arch Linux

```bash
sudo pacman -S tmux
```

## Use the config file from this repository

The config lives at `~/.config/tmux/tmux.conf`, which tmux 3.2+ reads
automatically. The repository's `install.sh` creates this symlink together with
the kitty, Neovim, and zsh links.

Use the following command only when installing tmux's configuration separately:

```bash
ln -s ~/<path_to_repo>/ok-dotfiles/tmux ~/.config/tmux
```

### Prerequisites

The config uses the [Tmux Plugin Manager (TPM)](https://github.com/tmux-plugins/tpm)
and it is already wired up in `tmux.conf`. TPM is bootstrapped automatically by
`install.sh` (see the root `README.md`).

Install the plugins with `prefix I` (Ctrl-b I).

## Cheatsheet

| Keybinding     | Action                              |
| -------------- | ----------------------------------- |
| Ctrl-b         | Prefix                              |
| Ctrl-b r       | Reload the config file              |
| Ctrl-b c       | Create a new window                 |
| Ctrl-b n       | Create a new window                 |
| Ctrl-b \|      | Split pane left/right               |
| Ctrl-b -       | Split pane top/bottom               |
| Ctrl-b p       | Open a popup in the current dir     |
| Ctrl-b h/j/k/l | Select pane left/down/up/right      |
| Ctrl-b H/J/K/L | Resize pane (10 cells)              |
| Ctrl-b [       | Enter copy mode                     |
| Ctrl-b v       | Start selection (copy mode)         |
| Ctrl-b y       | Copy selection (copy mode)          |
| Ctrl-b I       | Install tmux plugins                |
| Alt-1..9       | Switch to window 1..9               |
