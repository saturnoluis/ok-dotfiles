# Neovim

A minimal, Lazy.nvim-based Neovim configuration. Note: this is a plain
[lazy.nvim](https://github.com/folke/lazy.nvim) setup — not the
[LazyVim](https://www.lazyvim.org/) distribution.

## Requirements

- Neovim 0.9+
- git (to bootstrap lazy.nvim and clone plugins)
- A [Nerd Font](https://www.nerdfonts.com/) (for `nvim-web-devicons`)
- [ripgrep](https://github.com/BurntSushi/ripgrep) (for Telescope `live_grep`)
- [fd](https://github.com/sharkdp/fd) (optional, for Telescope `find_files`)
- A C compiler (for `:TSUpdate` treesitter parsers)

## Layout

```
nvim/
├── init.lua                     # Entry point
├── lazy-lock.json               # Pinned plugin versions
└── lua/
    ├── config/
    │   ├── lazy.lua             # lazy.nvim bootstrap + setup
    │   ├── options.lua          # Editor settings
    │   ├── keymaps.lua          # Custom keymaps
    │   └── autocmd.lua          # Autocommands
    └── plugins/
        ├── colorscheme.lua      # moonfly
        ├── nvim-cmp.lua         # Completion
        ├── telescope.lua        # Fuzzy finder
        ├── treesitter.lua       # Syntax highlighting
        ├── nvim-tree.lua        # File explorer
        ├── gitsigns.lua         # Git decorations
        ├── git-blame.lua        # Inline git blame
        ├── flash.lua            # Motion with search labels
        ├── which-key.lua        # Keybinding hints
        └── indent-blankline.lua # Indent guides
```

## Install

Install the latest stable Neovim release from the official pre-built archive.
For Linux x86_64, run:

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

Add the install directory to `PATH`:

```bash
export PATH="$PATH:/opt/nvim-linux-x86_64/bin"
```

This repository's zsh configuration already contains that `PATH` entry. See
the [official Neovim installation instructions](https://neovim.io/doc/install/)
for other platforms and architectures. ARM64 users should add
`/opt/nvim-linux-arm64/bin` to `PATH` in place of the x86_64 path above.

The config is symlinked to `~/.config/nvim` by `install.sh` (see the root
`README.md`). Then open Neovim and sync plugins:

```vim
:Lazy sync
```

`lazy-lock.json` pins exact plugin versions, so a fresh machine reproduces the
same environment. To upgrade Neovim itself, re-run the archive install above,
or run `./update.sh` at the repo root, which also restores plugins to the
versions pinned in `lazy-lock.json`.

## Plugins

| Plugin             | Purpose                            |
| ------------------ | ---------------------------------- |
| moonfly            | Colorscheme                        |
| nvim-cmp           | Completion (omni + buffer sources) |
| telescope.nvim     | Fuzzy finder                       |
| nvim-treesitter    | Syntax highlighting + parsers      |
| nvim-tree.lua      | File explorer                      |
| gitsigns.nvim      | Git status in the sign column      |
| git-blame.nvim     | Inline git blame (5s delay)        |
| flash.nvim         | Search-label motion                |
| which-key.nvim     | Keybinding hints                   |
| indent-blankline   | Indent guides                      |

## Keybindings

The leader key is `<Space>`.

### General

| Keybinding    | Action                     |
| ------------- | -------------------------- |
| `<Space>h`    | Move to start of line      |
| `<Space>l`    | Move to end of line        |
| `<Space>j`    | Previous buffer            |
| `<Space>k`    | Next buffer                |
| `<C-s>`       | Save                       |
| `<C-h/j/k/l>` | Move between windows       |
| `<Space>e`    | Open netrw file explorer   |
| `<Space>E`    | Toggle nvim-tree           |
| `<Space>?`    | Show keymaps (which-key)   |
| `s`           | Flash jump                 |

### Telescope

| Keybinding  | Action        |
| ----------- | ------------- |
| `<Space>ff` | Find files    |
| `<Space>fg` | Live grep     |
| `<Space>fo` | Old files     |
| `<Space>b`  | Switch buffer |

### Visual mode

| Keybinding   | Action                        |
| ------------ | ----------------------------- |
| `y`          | Yank to system clipboard      |
| `<Space>h/l` | Select to start/end of line   |
| `<Space>ss`  | Live grep the selection       |

### Gitsigns (default keymaps)

| Keybinding  | Action                    |
| ----------- | ------------------------- |
| `]c` / `[c` | Next / previous hunk      |
| `<Space>hs` | Stage hunk                |
| `<Space>hu` | Undo stage hunk           |
| `<Space>hr` | Reset hunk                |
| `<Space>hR` | Reset buffer              |
| `<Space>hp` | Preview hunk              |
| `<Space>hb` | Blame line                |
| `<Space>tb` | Toggle current-line blame |
| `<Space>td` | Toggle deleted            |
| `ih`        | Select hunk (text object) |

## Notes

- Treesitter parsers are installed automatically for the filetypes listed in
  `lua/plugins/treesitter.lua` (bash, c, cpp, css, dockerfile, html, javascript,
  lua, markdown, python, svelte, typescript, vue, yaml, and more).
- Spellcheck is enabled for English and Spanish.
- `moonfly` is applied as the colorscheme on startup.
- Completion word sources are disabled in markdown and plain-text files.
