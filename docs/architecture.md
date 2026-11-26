# Architecture

## Layered Loading Order

```
~/.zshenv          (ALL shells — XDG, PATH, EDITOR)
    └── ~/.zprofile    (login shells — Homebrew, Python, JDK)
        └── ~/.zshrc   (interactive shells only)
            ├── compinit (cached, 24h TTL)
            ├── config/zsh/options.zsh
            ├── config/zsh/aliases.zsh
            ├── config/zsh/functions.zsh
            ├── config/zsh/plugins.zsh
            └── config/zsh/prompt.zsh
```

## Single Source of Truth: `links.conf`

All `source → target` symlink mappings live in `links.conf`. Every tool (`install.sh`, `uninstall.sh`, `bin/dotfiles`, `Makefile`) reads from this one file. No mapping drift.

## XDG Base Directory Compliance

| Variable | Default |
|----------|---------|
| `XDG_CONFIG_HOME` | `~/.config` |
| `XDG_DATA_HOME` | `~/.local/share` |
| `XDG_STATE_HOME` | `~/.local/state` |
| `XDG_CACHE_HOME` | `~/.cache` |

Zsh history → `~/.local/state/zsh/history`  
Zsh compdump → `~/.cache/zsh/zcompdump-$ZSH_VERSION`

## Backup Strategy

Every replaced file/dir is copied to `~/.dotfiles-backup/YYYY-MM-DD_HH-MM-SS/` before removal, with a `manifest.txt` recording original paths.

```
~/.dotfiles-backup/
└── 2024-01-15_10-30-45/
    ├── manifest.txt
    ├── .zshrc
    ├── .gitconfig
    └── nvim/
```

## Neovim Plugin Architecture

```
init.lua
├── config/options.lua     — vim.opt settings
├── config/keymaps.lua     — global keymaps
├── config/autocmds.lua    — autocommands + LspAttach
└── config/lazy.lua        — lazy.nvim bootstrap
    └── plugins/
        ├── colorscheme.lua  (tokyonight, priority=1000, lazy=false)
        ├── snacks.lua       (dashboard, notifier, lazygit, terminal)
        ├── telescope.lua    (find_files, live_grep, oldfiles, buffers)
        ├── lsp.lua          (mason + mason-lspconfig + nvim-lspconfig)
        ├── completion.lua   (blink.cmp + LuaSnip + friendly-snippets)
        ├── treesitter.lua   (highlight + textobjects)
        ├── editor.lua       (conform, oil, which-key, trouble, comment, autopairs)
        ├── ui.lua           (lualine, bufferline, devicons)
        └── git.lua          (gitsigns)
```
