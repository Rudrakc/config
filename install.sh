#!/usr/bin/env bash
set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

info() { printf "\033[1;34m[info]\033[0m %s\n" "$1"; }
ok()   { printf "\033[1;32m[ok]\033[0m   %s\n" "$1"; }
warn() { printf "\033[1;33m[warn]\033[0m %s\n" "$1"; }

link() {
  local src="$1" dst="$2"
  if [ -L "$dst" ]; then
    rm "$dst"
  elif [ -e "$dst" ]; then
    warn "Backing up existing $dst to ${dst}.bak"
    mv "$dst" "${dst}.bak"
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  ok "Linked $dst -> $src"
}

# -----------------------------------------------------------
# 1. Homebrew
# -----------------------------------------------------------
if ! command -v brew &>/dev/null; then
  info "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  # Add brew to PATH for the rest of this script
  eval "$(/opt/homebrew/bin/brew shellenv)"
else
  ok "Homebrew already installed"
fi

# -----------------------------------------------------------
# 2. Taps
# -----------------------------------------------------------
info "Adding Homebrew taps..."
brew tap nikitabobko/tap  # aerospace

# -----------------------------------------------------------
# 3. Formulae
# -----------------------------------------------------------
FORMULAE=(
  bat
  cloudflared
  docker
  eza
  fd
  fzf
  gh
  git
  go
  imagemagick
  neovim
  node
  starship
  tmux
  yarn
  zoxide
)

info "Installing formulae..."
brew install "${FORMULAE[@]}"

# -----------------------------------------------------------
# 4. Casks
# -----------------------------------------------------------
CASKS=(
  aerospace
  alt-tab
  claude
  claude-code
  cursor
  figma
  gcloud-cli
  ghostty
  google-chrome
  microsoft-edge
  postico
  raycast
  spotify
  visual-studio-code
  warp
)

info "Installing casks..."
brew install --cask "${CASKS[@]}"

# -----------------------------------------------------------
# 5. Font
# -----------------------------------------------------------
info "Installing JetBrainsMono Nerd Font..."
brew install --cask font-jetbrains-mono-nerd-font

# -----------------------------------------------------------
# 6. Bun
# -----------------------------------------------------------
if ! command -v bun &>/dev/null; then
  info "Installing Bun..."
  curl -fsSL https://bun.sh/install | bash
else
  ok "Bun already installed"
fi

# -----------------------------------------------------------
# 7. Oh My Zsh + plugins
# -----------------------------------------------------------
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  info "Installing Oh My Zsh..."
  RUNZSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
else
  ok "Oh My Zsh already installed"
fi

ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
  info "Installing zsh-autosuggestions..."
  git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
  info "Installing zsh-syntax-highlighting..."
  git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

if [ ! -d "$ZSH_CUSTOM/plugins/zsh-completions" ]; then
  info "Installing zsh-completions..."
  git clone https://github.com/zsh-users/zsh-completions "$ZSH_CUSTOM/plugins/zsh-completions"
fi

# -----------------------------------------------------------
# 8. Symlinks
# -----------------------------------------------------------
info "Creating symlinks..."

# Shell
link "$DOTFILES/.zshrc" "$HOME/.zshrc"

# Neovim
link "$DOTFILES/nvim" "$HOME/.config/nvim"

# Starship
link "$DOTFILES/starship/starship.toml" "$HOME/.config/starship.toml"

# Ghostty
link "$DOTFILES/ghostty" "$HOME/.config/ghostty"

# Aerospace
link "$DOTFILES/aerospace" "$HOME/.config/aerospace"

# VS Code
VSCODE_DIR="$HOME/Library/Application Support/Code/User"
if [ -d "$HOME/Library/Application Support/Code" ]; then
  link "$DOTFILES/vscode/settings.json" "$VSCODE_DIR/settings.json"
  link "$DOTFILES/vscode/keybindings.json" "$VSCODE_DIR/keybindings.json"
else
  warn "VS Code not found — skipping VS Code symlinks"
fi

# Claude Code
link "$DOTFILES/.claude/settings.local.json" "$HOME/.claude/settings.local.json"

# Git
link "$DOTFILES/.gitconfig" "$HOME/.gitconfig"

# -----------------------------------------------------------
# 9. VS Code extensions
# -----------------------------------------------------------
if command -v code &>/dev/null; then
  info "Installing VS Code extensions..."
  while IFS= read -r ext; do
    [ -n "$ext" ] && code --install-extension "$ext" --force
  done < "$DOTFILES/vscode/extensions.txt"
else
  warn "VS Code CLI not found — skipping extension install"
fi

# -----------------------------------------------------------
# 10. macOS defaults
# -----------------------------------------------------------
info "Setting macOS defaults..."

# Dock
defaults write com.apple.dock tilesize -int 58
defaults write com.apple.dock autohide -bool true
killall Dock

# Finder
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Trackpad
defaults write NSGlobalDomain com.apple.trackpad.scaling -float 2

# -----------------------------------------------------------
# Done
# -----------------------------------------------------------
echo ""
ok "All done! Open a new terminal or run: source ~/.zshrc"
