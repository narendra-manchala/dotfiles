# config/zsh/options.zsh — shell options

# ── Directory navigation ───────────────────────────────────────────────────────
setopt AUTO_CD           # cd by typing directory name
setopt AUTO_PUSHD        # cd pushes old dir onto the stack
setopt PUSHD_IGNORE_DUPS # don't push duplicates
setopt PUSHD_SILENT      # don't print dir stack after pushd/popd

# ── Globbing ──────────────────────────────────────────────────────────────────
setopt EXTENDED_GLOB     # extended pattern matching
setopt GLOB_DOTS         # include dotfiles in globs
setopt NO_CASE_GLOB      # case-insensitive globbing

# ── Completion ────────────────────────────────────────────────────────────────
setopt ALWAYS_TO_END     # move cursor to end after completion
setopt AUTO_MENU         # show completion menu on successive tab press
setopt COMPLETE_IN_WORD  # complete from both ends of word
setopt NO_LIST_BEEP      # no beep on ambiguous completion

# Completion menu selection style
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' # case-insensitive
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:warnings' format '%F{red}-- no matches --%f'
zstyle ':completion::complete:*' use-cache yes
zstyle ':completion::complete:*' cache-path "$XDG_CACHE_HOME/zsh/zcompcache"

# ── Misc ──────────────────────────────────────────────────────────────────────
setopt INTERACTIVE_COMMENTS   # allow comments in interactive shell
setopt NO_BEEP                # no bell
setopt COMBINING_CHARS        # handle combining chars correctly
