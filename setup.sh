#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Installing dependencies via Homebrew..."
brew bundle --no-lock --file=/dev/stdin <<'EOF'
brew "tmux"
brew "neovim"
brew "ripgrep"
brew "fd"
brew "tree-sitter-cli"
brew "starship"
brew "stow"
EOF

echo "Ensuring Ghostty uses XDG config (~/.config/ghostty/config.ghostty)..."
GHOSTTY_MAC_CFG="$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
if [ -f "$GHOSTTY_MAC_CFG" ] && [ ! -L "$GHOSTTY_MAC_CFG" ]; then
  rm "$GHOSTTY_MAC_CFG"
fi

echo "Stowing configs..."
mkdir -p ~/.config
stow -R -t ~/.config ghostty tmux nvim starship
stow -R -t ~ zshrc

echo "Installing TPM (Tmux Plugin Manager)..."
TPM_DIR="$HOME/.tmux/plugins/tpm"
if [ ! -d "$TPM_DIR" ]; then
  git clone https://github.com/tmux-plugins/tpm "$TPM_DIR"
fi
TMUX_PLUGIN_MANAGER_PATH="$HOME/.tmux/plugins" "$TPM_DIR/bin/install_plugins"

echo "Syncing Neovim plugins..."
nvim --headless "+Lazy! sync" +qa

echo "Done! Reload Ghostty (Cmd+Shift+,) and run 'exec zsh' to apply shell changes."
