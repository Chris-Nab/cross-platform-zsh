# Cross-Platform Zsh, Starship & Ghostty Dotfiles

My personal cross-platform terminal and shell configuration for **Fedora Linux** and **macOS**, managed with [GNU Stow](https://gnu.org).

## What's Included
- **Shell:** [Zsh](https://zsh.org) + [Oh My Zsh](https://ohmyz.sh)
  - `zsh-autosuggestions` & `zsh-syntax-highlighting` (auto-detected per OS)
  - Modern Rust CLI aliases (`zoxide`, `fzf`, `eza`, `bat`)
  - Local machine secret support via `~/.zshrc.local` (untracked)
- **Prompt:** [Starship](https://starship.rs) (`~/.config/starship.toml`)
- **Terminal:** [Ghostty](https://ghostty.org) (`~/.config/ghostty/config`) with `Catppuccin Mocha`

---

## Quick Setup on a New Machine

### 1. Install Dependencies

**On Fedora Linux:**
```bash
sudo dnf install zsh stow git zsh-autosuggestions zsh-syntax-highlighting zoxide fzf eza bat ripgrep fd-find
sh -c "\$(curl -fsSL https://githubusercontent.com)"
curl -sS https://starship.rsinstall.sh | sh
```

**On macOS (Homebrew):**
```bash
brew install stow zsh-autosuggestions zsh-syntax-highlighting starship zoxide fzf eza bat ripgrep fd
sh -c "\$(curl -fsSL https://githubusercontent.com)"
```

### 2. Clone & Symlink with Stow
```bash
git clone https://github.com ~/dotfiles

# Back up any default config files if they exist
mv ~/.zshrc ~/.zshrc.backup 2>/dev/null || true
mv ~/.config/starship.toml ~/.config/starship.toml.backup 2>/dev/null || true
mv ~/.config/ghostty/config ~/.config/ghostty/config.backup 2>/dev/null || true

# Symlink everything into ~/
cd ~/dotfiles && stow .
source ~/.zshrc
```

## Managing Updates
Because Stow symlinks `~/.zshrc` and `~/.config/*` directly to `~/dotfiles`, any edits you make automatically appear in this repository:
```bash
cd ~/dotfiles
git add .
git commit -m "Update dotfiles"
git push
```
