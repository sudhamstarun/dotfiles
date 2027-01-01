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
cask "zed"
EOF

echo "Ensuring Ghostty uses XDG config (~/.config/ghostty/config.ghostty)..."
GHOSTTY_MAC_CFG="$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
if [ -f "$GHOSTTY_MAC_CFG" ] && [ ! -L "$GHOSTTY_MAC_CFG" ]; then
  rm "$GHOSTTY_MAC_CFG"
fi

echo "Stowing configs..."
mkdir -p ~/.config
stow -R -t ~/.config ghostty tmux nvim starship tinycast
stow -R -t ~ zshrc pi antigravity

echo "Setting pi theme to Catppuccin Mocha..."
PI_SETTINGS="$HOME/.pi/agent/settings.json"
if command -v python3 >/dev/null 2>&1; then
  python3 - "$PI_SETTINGS" <<'PYEOF'
import json, os, sys
path = sys.argv[1]
os.makedirs(os.path.dirname(path), exist_ok=True)
settings = {}
if os.path.isfile(path):
    try:
        with open(path) as f:
            settings = json.load(f)
        if not isinstance(settings, dict):
            settings = {}
    except (json.JSONDecodeError, ValueError):
        print(f"Warning: {path} is not valid JSON; recreating it.")
        settings = {}
settings["theme"] = "catppuccin-mocha"
with open(path, "w") as f:
    json.dump(settings, f, indent=2)
    f.write("\n")
PYEOF
fi

if command -v npm >/dev/null 2>&1; then
  if ! command -v agent-browser >/dev/null 2>&1; then
    echo "Installing agent-browser CLI..."
    npm install -g agent-browser --allow-scripts=agent-browser
  fi
  if [ -z "$(find "$HOME/.agent-browser/browsers" -maxdepth 1 -name 'chrome-*' 2>/dev/null)" ]; then
    echo "Installing Chrome for Testing via agent-browser..."
    agent-browser install
  fi
fi

if command -v pi >/dev/null 2>&1; then
  if ! grep -q "pi-agent-browser-native" "$PI_SETTINGS" 2>/dev/null; then
    echo "Installing pi-agent-browser-native for pi..."
    pi install npm:pi-agent-browser-native
  fi
fi

echo "Installing TPM (Tmux Plugin Manager)..."
TPM_DIR="$HOME/.tmux/plugins/tpm"
if [ ! -d "$TPM_DIR" ]; then
  git clone https://github.com/tmux-plugins/tpm "$TPM_DIR"
fi
TMUX_PLUGIN_MANAGER_PATH="$HOME/.tmux/plugins" "$TPM_DIR/bin/install_plugins"

echo "Syncing Neovim plugins..."
nvim --headless "+Lazy! sync" +qa

if [ "$(uname -s)" = "Darwin" ]; then
  echo "Stowing macOS automation..."
  stow -R -t ~ macos
  PLIST_PATH="$HOME/Library/LaunchAgents/com.user.menubar-by-power.plist"
  UID_NUM="$(id -u)"
  launchctl bootout "gui/$UID_NUM/com.user.menubar-by-power" 2>/dev/null || true
  launchctl bootstrap "gui/$UID_NUM" "$PLIST_PATH" 2>/dev/null || true

  if [ ! -d "/Applications/QuickPop.app" ] || ! command -v quickpop >/dev/null 2>&1; then
    echo "Installing quickpop..."
    curl -fsSL https://raw.githubusercontent.com/sudhamstarun/quickpop/main/scripts/install.sh | bash
  fi
  echo "Configuring quickpop file handlers (Zed stays as fallback when no tmux session is attached)..."
  quickpop setup --no-tmux
fi

echo "Done! Reload Ghostty (Cmd+Shift+,) and run 'exec zsh' to apply shell changes."
