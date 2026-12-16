# ok-dotfiles

My personal dotfiles and development environment. Configures the tools I use
every day: [kitty](https://sw.kovidgoyal.net/kitty/),
[tmux](https://github.com/tmux/tmux), [Neovim](https://neovim.io/), and
[zsh](https://www.zsh.org/).

## What's included

| Tool      | Path           | What it does                                        |
| --------- | -------------- | --------------------------------------------------- |
| kitty     | `kitty/`       | Terminal emulator config, themes, and icons         |
| tmux      | `tmux/`        | Terminal multiplexer config + TPM plugins           |
| Neovim    | `nvim/`        | Lazy.nvim-based editor config and plugins           |
| zsh       | `zsh/.zshrc`   | Shell config (oh-my-zsh, aliases, paths)            |

## How it works

Each top-level directory maps to its `~/.config` location via a symlink:

```
ok-dotfiles/kitty  ->  ~/.config/kitty
ok-dotfiles/nvim   ->  ~/.config/nvim
ok-dotfiles/tmux   ->  ~/.config/tmux
```

Because the symlink points at the repo, edits you make in this repository
(and commits you pull) are immediately reflected in your live config. The
zsh config lives at `~/.zshrc` and is linked the same way.

## Prerequisites

The configs expect the following to be installed. The `install.sh` script
only creates symlinks and bootstraps TPM; it does not install these.

| Tool       | Notes                                  |
| ---------- | -------------------------------------- |
| kitty      | Terminal emulator                      |
| tmux       | Version 3.1+ (reads `~/.config/tmux`)  |
| Neovim     | Version 0.9+ (Lazy.nvim requirement)   |
| zsh        | With [oh-my-zsh](https://ohmyz.sh/)    |
| fzf        | Fuzzy finder used in the shell         |
| nvm        | Node version manager (optional)        |
| git        | Required for TPM and Lazy.nvim          |

Example (Fedora):

```bash
sudo dnf install kitty tmux neovim zsh fzf git
```

## Install

Clone the repo and run the installer:

```bash
git clone https://github.com/saturnoluis/ok-dotfiles.git ~/Repos/ok-dotfiles
cd ~/Repos/ok-dotfiles
./install.sh
```

Then finish setup in each tool:

- **tmux** — press `prefix I` (Ctrl-b I) to install the plugins.
- **Neovim** — run `:Lazy sync` to install the plugins.
- **zsh** — restart your shell or `source ~/.zshrc`.

> Note: `~/.zshrc` and `~/.config/{kitty,nvim,tmux}` must not already exist as
> regular directories, otherwise the symlinks will be nested inside them. The
> installer uses `ln -sfn`, which will replace an existing symlink safely.

## Keymaps

- [kitty keybindings](kitty/README.md#keybindings)
- [tmux cheatsheet](tmux/README.md#cheatsheet)
- [Neovim keybindings](nvim/README.md#keybindings)

## License

[MIT](LICENSE)
