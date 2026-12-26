# oh-my-zsh config ******************************************

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="simple"

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled	# disable automatic updates
# zstyle ':omz:update' mode auto			# update automatically without asking
zstyle ':omz:update' mode reminder	# just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
zstyle ':omz:update' frequency 13

# Uncomment the following line to enable command auto-correction.
ENABLE_CORRECTION="true"

ZSH_TMUX_AUTOSTART="false"
ZSH_TMUX_AUTOQUIT="false"

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git tmux)

source $ZSH/oh-my-zsh.sh

# User configuration
# ******************************************

# Set nvim as default editor
export EDITOR=nvim
export VISUAL=nvim

# My paths
# ******************************************
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.opencode/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$HOME/.local/kitty.app/bin:$PATH"
export PATH="/var/lib/flatpak/exports/bin:$PATH"
export PATH="/opt/nvim-linux-x86_64/bin:$PATH"

# My aliases
# ******************************************
hi() {
  local ip up
  ip=$(ip -4 route get 1.1.1.1 2>/dev/null | awk '{print $NF; exit}')
  ip=${ip:-$(hostname -I 2>/dev/null | awk '{print $1}')}
  up=$(uptime -p 2>/dev/null | sed 's/^up //')
  print -r -- "Hello! I'm $(hostname)."
  print -r -- "Here's my IP: ${ip:-unknown}"
  [[ -n "$up" ]] && print -r -- "Uptime: $up"
}

alias home="clear && cd ~"
alias notes="nvim ~/.notes.md"
alias open="xdg-open"
alias python="python3"

# Prevent accidental removal
alias rm="rm -i"

# Enable fzf ketbinds
source <(fzf --zsh)

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion

# opencode
export PATH="$HOME/.opencode/bin:$PATH"
