#!/usr/bin/env bash
#
# ok-dotfiles update script.
#
# Updates the tools this repo configures: kitty (official installer), Neovim
# (official pre-built archive), tmux plugins (git pull), and Neovim plugins
# (lazy.nvim restore to lazy-lock.json pins). Each step asks before doing
# anything; answering "n" skips only that step. Neovim plugin versions stay
# pinned by nvim/lazy-lock.json; the restore resets plugins to those pins, it
# does not float them.
#
# Usage:
#   ./update.sh
#
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

info() { printf '  [ok] %s\n' "$1"; }
warn() { printf '  [!!] %s\n' "$1" >&2; }

ask() {
  local reply
  if ! read -r -p "  [??] $1 [Y/n] " reply; then
    printf '\n'
    return 1
  fi
  case "$reply" in
    n* | N*) return 1 ;;
    *) return 0 ;;
  esac
}

failures=()

# run <name> <step-function>: execute a step, record it on failure. A step
# returns 0 both on success and when deliberately skipped.
run() {
  local name="$1"
  shift
  if "$@"; then
    return 0
  fi
  warn "$name: update failed"
  failures+=("$name")
}

step_kitty() {
  local bin="$HOME/.local/kitty.app/bin/kitty"
  if [ ! -x "$bin" ]; then
    info "no official-installer kitty in ~/.local/kitty.app; skipping"
    return 0
  fi
  info "kitty current: $("$bin" --version)"
  ask "update kitty?" || { info "skipped kitty"; return 0; }
  curl -L https://sw.kovidgoyal.net/kitty/installer.sh | sh /dev/stdin
  info "kitty now: $("$bin" --version)"
}

step_nvim() {
  local arch dir bin tarball tmp
  case "$(uname -m)" in
    x86_64) arch="x86_64" ;;
    aarch64) arch="arm64" ;;
    *)
      warn "unsupported architecture $(uname -m); skipping"
      return 0
      ;;
  esac
  dir="/opt/nvim-linux-$arch"
  tarball="nvim-linux-$arch.tar.gz"
  bin="$dir/bin/nvim"
  if [ ! -x "$bin" ]; then
    warn "Neovim not found at $dir; skipping"
    return 0
  fi
  info "Neovim current: $("$bin" --version | head -1)"
  ask "update Neovim? (uses sudo to replace $dir)" ||
    { info "skipped Neovim"; return 0; }
  tmp="$(mktemp -d)"
  curl -L -o "$tmp/$tarball" \
    "https://github.com/neovim/neovim/releases/latest/download/$tarball"
  sudo rm -rf "$dir"
  sudo tar -C /opt -xzf "$tmp/$tarball"
  rm -rf "$tmp"
  info "Neovim now: $("$bin" --version | head -1)"
}

step_tmux_plugins() {
  ask "update tmux plugins?" || { info "skipped tmux plugins"; return 0; }
  local dir name status=0
  for dir in "$HOME"/.tmux/plugins/*; do
    [ -d "$dir/.git" ] || continue
    name="$(basename "$dir")"
    if git -C "$dir" pull --ff-only; then
      info "updated $name"
    else
      warn "could not fast-forward $name; skipping it"
      status=1
    fi
  done
  [ -d "$HOME/.tmux/plugins/tpm" ] || warn "TPM not installed; run install.sh"
  return "$status"
}

step_nvim_plugins() {
  ask "restore Neovim plugins to lazy-lock.json pins?" ||
    { info "skipped Neovim plugins"; return 0; }
  nvim --headless "+Lazy! restore" +qa
  info "lazy.nvim restore complete"
}

info "updating ok-dotfiles tools"

run "kitty" step_kitty
run "Neovim" step_nvim
run "tmux plugins" step_tmux_plugins
run "Neovim plugins" step_nvim_plugins

if [ "${#failures[@]}" -eq 0 ]; then
  info "done"
else
  warn "steps that failed: ${failures[*]}"
  exit 1
fi
