# zsh

This directory contains the zsh configuration linked to `~/.zshrc` by
`install.sh`. It uses [oh-my-zsh](https://ohmyz.sh/) with the `git` and `tmux`
plugins and sets Neovim as the default editor.

## Requirements

- zsh
- [oh-my-zsh](https://ohmyz.sh/)
- fzf, including its zsh integration
- git
- nvm (optional)

Install the distribution-provided packages first. On Fedora:

```bash
sudo dnf install zsh fzf git
```

Install oh-my-zsh using its official instructions before activating this
configuration. The config expects the installation at `~/.oh-my-zsh`.

## Configuration

The configuration:

- sets `nvim` as `EDITOR` and `VISUAL`;
- adds local binaries, Cargo, kitty, Flatpak, and the official Neovim archive
  to `PATH`;
- enables fzf keybindings;
- loads nvm when it is installed;
- provides shortcuts such as `home`, `notes`, and `open`.

Run `install.sh` from the repository root to link this file to `~/.zshrc`, then
restart zsh or run:

```bash
source ~/.zshrc
```
