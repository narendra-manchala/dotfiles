# Keybindings Reference

## Zsh

| Key | Action |
|-----|--------|
| `Ctrl+P / ↑` | History substring search up |
| `Ctrl+N / ↓` | History substring search down |
| `Ctrl+Left/Right` | Word navigation |
| `Home / End` | Line start/end |
| `Ctrl+R` | fzf history search |
| `Ctrl+T` | fzf file search |
| `Alt+C` | fzf cd into directory |

## Neovim — Leader Key: `Space`

### Finding (Telescope)
| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fr` | Recent files |
| `<leader>fb` | Buffers |
| `<leader>fh` | Help tags |
| `<leader>fw` | Grep word under cursor |

### LSP
| Key | Action |
|-----|--------|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `gr` | References |
| `gi` | Implementation |
| `K` | Hover docs |
| `<leader>ca` | Code action |
| `<leader>rn` | Rename symbol |
| `[d / ]d` | Prev/next diagnostic |

### File / Explorer
| Key | Action |
|-----|--------|
| `<leader>e` or `-` | Oil file explorer |
| `<leader>gg` | Lazygit |
| `<leader>tt` | Terminal |

### Buffers
| Key | Action |
|-----|--------|
| `Shift+H / Shift+L` | Prev/next buffer |
| `<leader>bd` | Delete buffer |

### Diagnostics
| Key | Action |
|-----|--------|
| `<leader>xx` | Toggle Trouble |
| `<leader>xd` | Document diagnostics |

### Git (gitsigns)
| Key | Action |
|-----|--------|
| `]h / [h` | Next/prev hunk |
| `<leader>gs` | Stage hunk |
| `<leader>gr` | Reset hunk |
| `<leader>gS` | Stage buffer |
| `<leader>gb` | Blame line (full) |
| `<leader>gB` | Toggle inline blame |
| `<leader>gp` | Preview hunk |

### Editing
| Key | Action |
|-----|--------|
| `<leader>uf` | Toggle format-on-save |
| `<leader>cf` | Format buffer now |
| `<Esc>` | Clear search highlight |
| `<A-j/k>` | Move line up/down |
| `> / <` (visual) | Indent keep selection |

### Windows
| Key | Action |
|-----|--------|
| `Ctrl+H/J/K/L` | Navigate panes (synced with tmux) |
| `Ctrl+Arrow` | Resize splits |

## Tmux — Prefix: `Ctrl+A`

| Key | Action |
|-----|--------|
| `Prefix + \|` | Split horizontal |
| `Prefix + -` | Split vertical |
| `Prefix + c` | New window |
| `Ctrl+H/J/K/L` | Navigate panes (vim-tmux-navigator) |
| `Alt+H/L` | Prev/next window |
| `Alt+1-5` | Switch to window N |
| `Prefix + H/J/K/L` | Resize pane |
| `Prefix + r` | Reload config |
| `Prefix + [` | Enter copy mode (vi keys) |
| `v` (copy mode) | Begin selection |
| `y` (copy mode) | Yank & cancel |

## Yazi

| Key | Action |
|-----|--------|
| `h/j/k/l` | Navigate |
| `Enter` / `l` | Enter dir / open file |
| `Backspace` / `h` | Go to parent |
| `Space` | Toggle select |
| `y/x/p` | Copy/cut/paste |
| `d/D` | Trash/delete |
| `a/r` | Create/rename |
| `.` | Toggle hidden files |
| `s/S` | Search (fd/rg) |
| `z/Z` | zoxide/fzf jump |
| `q` | Quit |
