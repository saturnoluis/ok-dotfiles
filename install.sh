#!/usr/bin/env bash
#
# ok-dotfiles install script.
#
# Idempotent: safe to run as many times as you like. It (re)creates symlinks
# from this repo into ~/.config and ~, and bootstraps the Tmux Plugin Manager.
#
# Usage:
#   ./install.sh
#
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}"
TPM_DIR="$HOME/.tmux/plugins/tpm"

info() { printf '  [ok] %s\n' "$1"; }

# Create symlinks: repo dirs map to ~/.config/<name>, zshrc maps to ~/.zshrc.
mkdir -p "$CONFIG_DIR"

link() {
  local src="$1" dst="$2"
  ln -sfn "$src" "$dst"
  info "linked $dst -> $src"
}

link "$DOTFILES/kitty" "$CONFIG_DIR/kitty"
link "$DOTFILES/nvim"  "$CONFIG_DIR/nvim"
link "$DOTFILES/tmux"  "$CONFIG_DIR/tmux"
link "$DOTFILES/zsh/.zshrc" "$HOME/.zshrc"

# Bootstrap TPM (Tmux Plugin Manager) if not already present.
if [ ! -d "$TPM_DIR" ]; then
  info "cloning TPM into $TPM_DIR"
  git clone --depth 1 https://github.com/tmux-plugins/tpm "$TPM_DIR"
else
  info "TPM already installed at $TPM_DIR"
fi

cat <<'EOF'

Done. Next steps:
  1. Open tmux and press <prefix> I to install the tmux plugins.
  2. Open Neovim and run :Lazy sync to install/update plugins.
  3. Restart your shell (or `source ~/.zshrc`) to pick up the zsh config.
EOF
