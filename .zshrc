# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Leave blank so Starship controls the prompt
ZSH_THEME=""

# Standard Oh My Zsh plugins
plugins=(git)

source $ZSH/oh-my-zsh.sh

# Preferred editor
export EDITOR='nvim'

# --- OS-Specific Configuration ---
if [[ "$OSTYPE" == "darwin"* ]]; then
  # macOS (Homebrew)
  [[ -x /opt/homebrew/bin/brew ]] && eval "$(/opt/homebrew/bin/brew shellenv)"
  BREW_PREFIX=$(brew --prefix 2>/dev/null)
  [[ -f "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh" ]] && source "$BREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
  [[ -f "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" ]] && source "$BREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
  # Fedora Linux
  alias update='sudo dnf upgrade --refresh'
  [[ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]] && source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
  [[ -f /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]] && source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
fi

# --- Universal CLI Upgrades ---
command -v zoxide >/dev/null && eval "$(zoxide init zsh)"
command -v fzf >/dev/null && source <(fzf --zsh)
command -v eza >/dev/null && alias ls="eza --icons --group-directories-first"
command -v eza >/dev/null && alias ll="eza -la --icons --git --group-directories-first"
command -v eza >/dev/null && alias tree="eza --tree --icons"
command -v bat >/dev/null && alias cat="bat --paging=never"

# --- Local Machine Secrets (Untracked by Git) ---
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

# --- Initialize Starship Prompt ---
command -v starship >/dev/null && eval "$(starship init zsh)"
