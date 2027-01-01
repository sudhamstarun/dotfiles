<div align="center">

# Dotfiles

**Personal macOS dev environment — Ghostty, tmux, Neovim, Zsh & Starship themed with Catppuccin Mocha.**

[![macOS](https://img.shields.io/badge/macOS-000000?style=flat-square&logo=apple&logoColor=white)](#)
[![Neovim](https://img.shields.io/badge/Neovim-57A143?style=flat-square&logo=neovim&logoColor=white)](#neovim)
[![tmux](https://img.shields.io/badge/tmux-1BB91F?style=flat-square&logo=tmux&logoColor=white)](#tmux)
[![Theme: Catppuccin Mocha](https://img.shields.io/badge/Theme-Catppuccin%20Mocha-cba6f7?style=flat-square)](https://github.com/catppuccin/catppuccin)

</div>

---

## Quick Start

```bash
./setup.sh
```

Uses GNU Stow to symlink configs:
- `ghostty/` → `~/.config/ghostty/config.ghostty`
- `tmux/` → `~/.config/tmux/` (`tmux.conf`, `scripts/dev-layout.sh`)
- `nvim/` → `~/.config/nvim/` (`init.lua`, `lua/`)
- `starship/` → `~/.config/starship.toml`
- `zshrc/` → `~/.zshrc`
- `pi/` → `~/.pi/` (Catppuccin Mocha theme for the pi harness)
- `antigravity/` → `~/.gemini/config/rules/` (default global rules for Antigravity, e.g. `ste100.md`)

## Components

| Tool | Role | Theme |
| --- | --- | --- |
| **Ghostty** | Terminal emulator (`JetBrains Mono`, 16pt) | `Catppuccin Mocha` (built-in) |
| **tmux** | Terminal multiplexer (`Ctrl+a` prefix, TPM) | `catppuccin/tmux` v2 (`mocha`) |
| **Neovim** | Editor (`lazy.nvim`, native LSP, Treesitter, `blink.cmp`) | `catppuccin/nvim` (`catppuccin-mocha`) |
| **Starship** | Shell prompt (minimal left, context right) | `catppuccin_mocha` palette |
| **Zsh** | Shell (`EDITOR=nvim`, `agy`, pyenv, bun) | Inherits Ghostty palette |
| **Antigravity CLI (`agy`)** | AI coding assistant | Run `/theme` inside `agy` and select **Catppuccin Mocha** |
| **pi harness** | AI coding agent | `catppuccin-mocha` theme + `pi-agent-browser-native` (installed by `setup.sh`) |

## Ghostty

- **Config**: `~/.config/ghostty/config.ghostty`
- **Theme**: `Catppuccin Mocha` (built-in)
- **Font**: `JetBrains Mono` (size 16)
- **Reload**: `Cmd+Shift+,`

> On macOS, `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty` overrides `~/.config/ghostty/config.ghostty`. `setup.sh` removes the Application Support file so the stowed XDG config is the single source of truth.

## tmux

- **Prefix**: `Ctrl+a`
- **Plugins** (installed to `~/.tmux/plugins` via TPM, outside this repo):
  - `catppuccin/tmux` (v2, Mocha, rounded window tabs)
  - `christoomey/vim-tmux-navigator` (seamless `Ctrl+h/j/k/l` across Neovim splits & tmux panes)
  - `tmux-plugins/tmux-sensible`, `tmux-yank`, `tmux-resurrect`, `tmux-continuum`

### Keybindings

- `Ctrl+a c`: New window (keeps current directory)
- `Ctrl+a v` or `Ctrl+a |`: Horizontal split (left/right)
- `Ctrl+a s` or `Ctrl+a -`: Vertical split (top/bottom)
- `Ctrl+h/j/k/l`: Navigate seamlessly across tmux panes and Neovim splits
- `Ctrl+a H/J/K/L`: Resize pane (repeatable)
- `Ctrl+a D`: Dev layout — 70% `nvim` (left) + 30% `agy` (right)
- `Ctrl+a S` / `Ctrl+a N`: Choose / create session
- `Ctrl+a r`: Reload `tmux.conf`
- `Ctrl+a I`: Install/update TPM plugins

## Neovim

Lightweight modular `lazy.nvim` setup targeting Neovim 0.11+ (`<Space>` leader):

- **Theme & UI**: `catppuccin/nvim` (Mocha) + `lualine.nvim` + `which-key.nvim` + `indent-blankline.nvim`
- **Navigation & Search**: `telescope.nvim` (`fzf-native`), `neo-tree.nvim`, `vim-tmux-navigator`
- **Code Intelligence**: `mason.nvim` + `mason-lspconfig.nvim` + native `vim.lsp.config` (`lua_ls`, `pyright`, `ts_ls`, `bashls`, `jsonls`), `blink.cmp` + `friendly-snippets`, `nvim-treesitter` (`main` branch)
- **Git & Editing**: `gitsigns.nvim`, `nvim-autopairs`

### Keybindings

- `<leader>e`: Toggle Neo-tree file explorer
- `<leader>ff` / `<C-p>`: Find files (Telescope)
- `<leader>fg`: Live grep (ripgrep)
- `<leader>fb` / `<leader>fr`: Buffers / recent files
- `<leader>fd`: Diagnostics
- `gd` / `gr` / `gi` / `K`: Definition / references / implementation / hover
- `<leader>rn` / `<leader>ca` / `<leader>cf`: Rename / code action / format
- `[d` / `]d`: Previous / next diagnostic
- `<leader>sv` / `<leader>sh` / `<leader>sx`: Vertical / horizontal / close split
- `<S-h>` / `<S-l>` / `<leader>bd`: Previous / next / delete buffer

## Structure

```text
dotfiles/
├── ghostty/ghostty/
│   └── config.ghostty
├── tmux/tmux/
│   ├── tmux.conf
│   └── scripts/dev-layout.sh
├── nvim/nvim/
│   ├── init.lua
│   └── lua/
│       ├── config/{options,keymaps,autocmds,lazy}.lua
│       └── plugins/{colorscheme,treesitter,telescope,explorer,lsp,completion,tmux,editor}.lua
├── starship/
│   └── starship.toml
├── zshrc/
│   └── .zshrc
├── pi/.pi/agent/themes/
│   └── catppuccin-mocha.json
├── antigravity/.gemini/config/rules/
│   └── ste100.md
├── setup.sh
└── README.md
```
