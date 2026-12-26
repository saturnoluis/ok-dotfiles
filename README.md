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
creates symlinks, bootstraps TPM, and installs opencode; it does not install
the other tools.

| Tool       | Notes                                                            |
| ---------- | ---------------------------------------------------------------- |
| kitty      | Official upstream installer (see below)                         |
| tmux       | Version 3.2+ (reads `~/.config/tmux`)                            |
| Neovim     | Official archive; version 0.9+ is required by this config      |
| zsh        | With [oh-my-zsh](https://ohmyz.sh/)                              |
| fzf        | Fuzzy finder used in the shell                                   |
| git        | Required for TPM and lazy.nvim                                   |
| ripgrep    | Required for Telescope `live_grep`                               |
| fd         | Optional, used by Telescope `find_files`                         |
| C compiler | Required to compile Treesitter parsers                           |
| nvm        | Node version manager (optional)                                  |

Install the distribution-provided prerequisites on Fedora:

```bash
sudo dnf install tmux zsh fzf git ripgrep fd-find gcc make curl
```

Install kitty from the official source:

```bash
curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
```

Install the latest stable Neovim release from the official archive. For Linux
x86_64, run:

```bash
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo rm -rf /opt/nvim-linux-x86_64
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
```

For Linux ARM64, use the ARM64 archive and matching installation directory:

```bash
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-arm64.tar.gz
sudo rm -rf /opt/nvim-linux-arm64
sudo tar -C /opt -xzf nvim-linux-arm64.tar.gz
export PATH="$PATH:/opt/nvim-linux-arm64/bin"
```

The repository's zsh configuration already adds the x86_64 Neovim directory to
`PATH`. ARM64 users should add the ARM64 `PATH` entry above to `~/.zshrc`.

Install opencode from the official installer:

```bash
curl -fsSL https://opencode.ai/v2/install | bash
```

Install [oh-my-zsh](https://ohmyz.sh/) separately before starting a shell with
this configuration.

## Install

Clone the repo and run the installer after installing the prerequisites:

```bash
git clone https://github.com/saturnoluis/ok-dotfiles.git ~/Repos/ok-dotfiles
cd ~/Repos/ok-dotfiles
./install.sh
```

Before running the installer, back up or remove any existing regular files or
directories at `~/.config/kitty`, `~/.config/nvim`, `~/.config/tmux`, and
`~/.zshrc`. The installer replaces existing symlinks but does not migrate
existing configuration files.

Then finish setup in each tool:

- **kitty** — the installer also writes a kitty desktop entry into
  `~/.local/share/applications/` for GNOME's app grid (see the
  [kitty README](kitty/README.md#desktop-entry)).
- **tmux** — press `prefix I` (Ctrl-b I) to install the plugins.
- **Neovim** — run `:Lazy sync` to install the plugins.
- **zsh** — restart your shell or `source ~/.zshrc`.
- **opencode** — the installer installs it into `~/.opencode/bin`; update it
  with `opencode upgrade` (OpenCode notifies by default rather than
  auto-installing).

> Note: `~/.zshrc` and `~/.config/{kitty,nvim,tmux}` must not already exist as
> regular directories, otherwise the symlinks will be nested inside them. The
> installer uses `ln -sfn`, which replaces an existing symlink safely.

## Update

Run the updater to refresh the tools this repo configures:

```bash
./update.sh
```

Each step asks before doing anything, so you can skip what you don't want
touched: kitty via the official installer, Neovim via the official archive
(uses `sudo` to replace `/opt/nvim-linux-x86_64`), tmux plugins via
`git pull --ff-only`, and Neovim plugins via a lazy.nvim restore that resets
them to the versions pinned in `nvim/lazy-lock.json`. The updater never floats
Neovim plugin versions; to upgrade plugins deliberately, run `:Lazy update`
inside Neovim and commit the new `nvim/lazy-lock.json`. Distribution-managed
packages (tmux, zsh, fzf, ripgrep, and so on) are updated with your package
manager, not this script. opencode updates itself with `opencode upgrade`
(or `/update` inside the TUI), so it is not part of `update.sh`.

## Keymaps

- [kitty keybindings](kitty/README.md#keybindings)
- [tmux cheatsheet](tmux/README.md#cheatsheet)
- [Neovim keybindings](nvim/README.md#keybindings)

## Commonly Used Tools

These are part of my broader terminal workflow but are not required to use the
configurations in this repository:

| Area                  | Tools                                  |
| --------------------- | -------------------------------------- |
| Version control        | `git`                                  |
| Editors and terminals  | `nvim`, `tmux`                         |
| JavaScript development | `npm`, `deno`                          |
| AI and development     | `opencode`                             |
| Search and shell       | `fzf`, `ripgrep`, `grep`, `curl`       |
| Containers and apps    | `podman`, `flatpak`                    |
| Remote access          | `ssh`, `rsync`                         |
| File navigation        | `bat`, `ranger`, `yazi`                |

## License

[MIT](LICENSE)
