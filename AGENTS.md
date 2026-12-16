# AGENTS.md

Instructions for AI agents working in this repository.

## Context

Personal dotfiles for a terminal-centric development environment: kitty
(terminal), tmux (multiplexer), Neovim (editor), and zsh (shell). The repo is
MIT-licensed and intended to be public.

To build a mental model, start with `README.md`, then `install.sh`, then the
per-tool READMEs in `kitty/`, `tmux/`, `nvim/`, and `zsh/`.

Documentation should keep the installation policy consistent: kitty should be
documented using its official installer, Neovim using its official pre-built
archive, and tmux plus shell dependencies using distribution packages where
available.

## How the config is applied

Each top-level directory maps to a `~/.config` entry via a symlink:

```
kitty/      -> ~/.config/kitty
tmux/       -> ~/.config/tmux
nvim/       -> ~/.config/nvim
zsh/.zshrc  -> ~/.zshrc
```

`install.sh` creates these symlinks (idempotently, with `ln -sfn`) and
bootstraps TPM. Because the repo directories are symlinked into `~/.config`,
edits made in this repo are immediately live. Folder names are load-bearing: a
top-level directory must match the `~/.config` name of the tool it configures.

## Workflow

Plan, then develop, then test, and only then ask for permission to commit.
Do not commit, amend, or push unless the user explicitly asks.
Do not run tmux commands that kill a server or terminate existing tmux
sessions. Use a uniquely named tmux socket for verification when needed.

## Structure rules

- One top-level directory per tool (`kitty/`, `tmux/`, `nvim/`, `zsh/`). Do not
  add new top-level directories without a reason.
- The zsh config lives at `zsh/.zshrc` (linked to `~/.zshrc`), not under
  `~/.config`.
- Do not vendor third-party plugins or themes. TPM clones tmux plugins into
  `~/.tmux/plugins` (outside this repo); lazy.nvim clones Neovim plugins into
  Neovim's data directory. `tmux/tmux.conf` runs `~/.tmux/plugins/tpm/tpm`.
- `nvim/lazy-lock.json` is tracked and pins exact plugin versions. Keep it
  committed; it is what makes installs reproducible.
- Never commit secrets. Before committing, check `zsh/.zshrc` and any config for
  tokens, keys, passwords, or personal info. Use `$HOME` rather than hardcoded
  paths such as `/home/<user>`.
- The Neovim config is plain lazy.nvim, not the LazyVim distribution.

## Commit rules

Use the Conventional Commits format: a `type:` prefix followed by a short,
imperative summary (e.g. `feat: add tmux session picker`). Common types are
`feat:`, `fix:`, `chore:`, `docs:`, and `style:`.

The commit body describes the changes in one or a few plain paragraphs (no
bullets or other visual aids), wrapped at 80 characters.

## Verification before committing

```bash
bash -n install.sh
zsh -n zsh/.zshrc
tmux -L ok-dotfiles-check -f tmux/tmux.conf start-server
nvim --headless -u nvim/init.lua '+q'   # bootstraps lazy.nvim on first run
```

The Neovim verification command may clone lazy.nvim and plugins into Neovim's
data directory. It does not modify the repository, but it does require network
access on a fresh machine.
