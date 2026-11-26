# dotfiles

A clean, fast, modular dotfiles setup for macOS — Zsh + Starship, Neovim (lazy.nvim), Tmux, and a curated CLI toolchain.

## Quick Install

```bash
git clone https://github.com/narendramanchala/dotfiles ~/dotfiles
cd ~/dotfiles
./install.sh
exec zsh -l
```

## What's Inside

| Component | Stack |
|-----------|-------|
| Shell | Zsh (modular, no OMZ) + Starship prompt |
| Editor | Neovim 0.11+ with lazy.nvim (LSP, Treesitter, blink.cmp) |
| Multiplexer | Tmux 3.x + TPM |
| Colorscheme | Tokyo Night (moon) everywhere |
| File manager | Yazi |
| Git UI | Lazygit + delta diffs |
| Tools | bat, eza, fzf, zoxide, direnv, btop, ripgrep, fd |

## Install Options

```bash
./install.sh --dry-run          # Preview all actions
./install.sh --no-brew          # Skip brew bundle
./install.sh --clean-nvim       # Also wipe Neovim data/state/cache
./install.sh --force            # Skip confirmation prompts
./install.sh --non-interactive  # For CI/scripted use
```

## Daily Management

```bash
dotfiles install    # Full install
dotfiles link       # Symlink only
dotfiles doctor     # Health check
dotfiles update     # git pull + re-link
dotfiles edit       # Open in $EDITOR
dotfiles backup     # Manual timestamped backup
dotfiles restore    # Restore from backup
```

## Directory Structure

```
~/dotfiles/
├── home/           Dotfiles linked to ~/
├── config/         XDG configs linked to ~/.config/
│   ├── zsh/        Modular Zsh configuration
│   ├── nvim/       Neovim (lazy.nvim)
│   ├── starship.toml
│   ├── git/
│   └── ...
├── bin/            CLI tools: dotfiles, dotfiles-doctor
├── scripts/        backup.sh, bootstrap.sh, macos-defaults.sh
├── docs/           Architecture, keybindings, troubleshooting
├── Brewfile        Cross-platform CLI tools
├── Brewfile.macos  macOS-specific casks
├── install.sh
├── uninstall.sh
├── links.conf      Single source of truth for all symlinks
└── Makefile
```

## Safety

- Every replaced file is backed up to `~/.dotfiles-backup/YYYY-MM-DD_HH-MM-SS/` with a `manifest.txt`.
- `~/.oh-my-zsh` and `~/.p10k.zsh` are left **untouched** (just no longer sourced).
- `~/.ssh`, cloud credentials, `.npmrc`, and secrets are **never touched or tracked**.
- Rollback: `dotfiles restore` or restore manually from `~/.dotfiles-backup/`.

## Local Overrides

| File | Purpose |
|------|---------|
| `~/.config/zsh/local.zsh` | Machine-specific aliases, PATH additions |
| `~/.config/zsh/secrets.zsh` | API keys, tokens (never committed) |
| `~/.config/git/local.gitconfig` | Git identity (name, email) |

See `config/zsh/local.zsh.example` and `config/git/local.gitconfig.example` for templates.

## Requirements

- macOS (Apple Silicon recommended)
- [Homebrew](https://brew.sh)
- [Meslo Nerd Font](https://github.com/ryanoasis/nerd-fonts) (for Starship glyphs)
- Neovim ≥ 0.11

## Documentation

- [Architecture](docs/architecture.md)
- [Keybindings](docs/keybindings.md)
- [New Machine Setup](docs/new-machine.md)
- [Maintenance](docs/maintenance.md)
- [Troubleshooting](docs/troubleshooting.md)
- [Design Decisions](docs/decisions.md)
