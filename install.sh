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
OPENCODE_BIN="$HOME/.opencode/bin/opencode"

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

# Desktop integration: the official kitty installer ships a desktop entry and
# icon, but they reference "kitty" by name, which the GNOME session PATH and
# icon theme do not know about. Install patched copies pointing at the real
# paths. Skipped when kitty was installed from a distro package, which already
# installs a working entry system-wide.
KITTY_BIN="$HOME/.local/kitty.app/bin/kitty"
KITTY_APPS="$HOME/.local/kitty.app/share/applications"
KITTY_ICON="$HOME/.local/kitty.app/share/icons/hicolor/256x256/apps/kitty.png"
LOCAL_APPS="$HOME/.local/share/applications"

if [ -x "$KITTY_BIN" ] && [ -f "$KITTY_APPS/kitty.desktop" ]; then
  mkdir -p "$LOCAL_APPS"
  for entry in kitty.desktop kitty-open.desktop; do
    if [ -f "$KITTY_APPS/$entry" ]; then
      # Remove first so a stale symlink to a repo file can't be written through.
      rm -f "$LOCAL_APPS/$entry"
      sed -e "s|Exec=kitty|Exec=$KITTY_BIN|g" \
          -e "s|Icon=kitty|Icon=$KITTY_ICON|g" \
          "$KITTY_APPS/$entry" > "$LOCAL_APPS/$entry"
      info "installed $LOCAL_APPS/$entry"
    fi
  done
  if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$LOCAL_APPS"
  fi
else
  info "no official-installer kitty in ~/.local/kitty.app; skipping desktop entry"
fi

# Bootstrap TPM (Tmux Plugin Manager) if not already present.
if [ ! -d "$TPM_DIR" ]; then
  info "cloning TPM into $TPM_DIR"
  git clone --depth 1 https://github.com/tmux-plugins/tpm "$TPM_DIR"
else
  info "TPM already installed at $TPM_DIR"
fi

# Install opencode with its official installer. Use --no-modify-path so the
# installer does not edit the tracked ~/.zshrc symlink; PATH is set in zsh/.zshrc.
if command -v opencode >/dev/null 2>&1 || [ -x "$OPENCODE_BIN" ]; then
  info "opencode already installed"
else
  info "installing opencode into $HOME/.opencode/bin"
  curl -fsSL https://opencode.ai/v2/install | bash -s -- --no-modify-path
  info "installed opencode"
fi

cat <<'EOF'

Done. Next steps:
  1. Open tmux and press <prefix> I to install the tmux plugins.
  2. Open Neovim and run :Lazy sync to install/update plugins.
  3. Restart your shell (or `source ~/.zshrc`) to pick up the zsh config.
EOF
