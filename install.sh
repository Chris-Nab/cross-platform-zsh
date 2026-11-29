#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "🚀 Starting cross-platform dotfiles setup..."

# 1. Install OS-specific packages
if [[ "$OSTYPE" == "linux-gnu"* ]]; then
  if command -v dnf >/dev/null 2>&1; then
    echo "📦 Detected Fedora. Installing packages via dnf..."
    sudo dnf install -y zsh stow git curl zsh-autosuggestions zsh-syntax-highlighting zoxide fzf eza bat ripgrep fd-find
  else
    echo "⚠️  Non-Fedora Linux detected. Please install zsh, stow, starship, and CLI tools manually."
  fi

  # Install Starship if not present
  if ! command -v starship >/dev/null 2>&1; then
    echo "✨ Installing Starship..."
    curl -sS https://starship.rs | sh -s -- -y
  fi

elif [[ "$OSTYPE" == "darwin"* ]]; then
  echo "🍎 Detected macOS. Checking Homebrew..."
  if ! command -v brew >/dev/null 2>&1; then
    echo "🍺 Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://githubusercontent.com)"
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi
  echo "📦 Installing packages via Homebrew..."
  brew install stow zsh-autosuggestions zsh-syntax-highlighting starship zoxide fzf eza bat ripgrep fd
else
  echo "❌ Unsupported OS: $OSTYPE"
  exit 1
fi

# 2. Install Oh My Zsh (unattended, keeping existing .zshrc)
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "🎨 Installing Oh My Zsh..."
  sh -c "$(curl -fsSL https://githubusercontent.com)" "" --unattended --keep-zshrc
fi

# 3. Back up any pre-existing non-symlinked configs
echo "🗂️  Backing up any existing configs..."
for file in "$HOME/.zshrc" "$HOME/.config/starship.toml" "$HOME/.config/ghostty/config"; do
  if [ -f "$file" ] && [ ! -L "$file" ]; then
    mv "$file" "${file}.backup.$(date +%Y%m%d%H%M%S)"
    echo "   Backed up $file"
  fi
done

# 4. Symlink dotfiles using GNU Stow
echo "🔗 Symlinking dotfiles with Stow..."
mkdir -p "$HOME/.config/ghostty"
cd "$DOTFILES_DIR"
stow .

# 5. Set Zsh as default shell if it isn't already
if [ "$(basename "$SHELL")" != "zsh" ] && command -v zsh >/dev/null 2>&1; then
  echo "🐚 Changing default shell to Zsh..."
  chsh -s "$(which zsh)"
fi

echo "✅ Setup complete! Restart your terminal or run: exec zsh"
