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

## One-Command Setup (Fedora & macOS)

Clone the repository and run the automated bootstrap script:

```bash
git clone https://github.com ~/dotfiles && ~/dotfiles/install.sh
```

The script automatically:
1. Installs all dependencies (`zsh`, `stow`, `starship`, `zoxide`, `fzf`, `eza`, `bat`, `ripgrep`, `fd`, and Zsh plugins) via `dnf` or `brew`.
2. Installs **Oh My Zsh** unattended.
3. Backs up any existing `.zshrc`, `starship.toml`, or Ghostty `config` files.
4. Symlinks everything cleanly into `~/` using `stow .`.
5. Sets **Zsh** as your default shell.

## Managing Updates
Because Stow symlinks `~/.zshrc` and `~/.config/*` directly to `~/dotfiles`, any edits you make automatically appear in this repository:
```bash
cd ~/dotfiles
git add .
git commit -m "Update dotfiles"
git push
```
