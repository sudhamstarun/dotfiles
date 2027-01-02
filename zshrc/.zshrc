# Starship prompt
export STARSHIP_CONFIG="$HOME/.config/starship.toml"
eval "$(starship init zsh)"

# Homebrew
export PATH="/opt/homebrew/bin:$PATH"

# User local binaries (includes Antigravity CLI `agy`)
export PATH="$HOME/.local/bin:$PATH"

# pyenv
export PATH="$HOME/.pyenv/bin:$PATH"
if command -v pyenv >/dev/null 2>&1; then
    eval "$(pyenv init --path)"
    eval "$(pyenv virtualenv-init -)"
fi

# Bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
[ -s "$BUN_INSTALL/_bun" ] && source "$BUN_INSTALL/_bun"

# Default editor
export EDITOR="nvim"
export VISUAL="nvim"

# Splash local server port (avoids Atrium on 8000)
export SPLASH_PORT=8080

# Machine-local secrets and overrides (untracked, e.g. HF_TOKEN)
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

# Aliases
alias ls='ls -la'
alias v='nvim'
alias ta='tmux attach'
alias tl='tmux ls'
alias tn='tmux new-session -s'
