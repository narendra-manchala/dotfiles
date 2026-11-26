# ~/.zshenv — sourced for ALL shells (login, interactive, scripts)
# Keep this file FAST and MINIMAL. No output. No interactive features.

# ── XDG Base Directory ─────────────────────────────────────────────────────────
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"

# ── Core editor / pager ────────────────────────────────────────────────────────
export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less"

# MANPAGER: use bat if available, else fall back to less
if command -v bat &>/dev/null; then
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
  export MANROFFOPT="-c"
else
  export MANPAGER="less -R"
fi

# ── Eliminate duplicate PATH entries ──────────────────────────────────────────
typeset -U path PATH

# ── Conditional PATH additions ────────────────────────────────────────────────
# Only prepend a directory if it actually exists on disk.

# ~/.local/bin (user scripts)
[[ -d "$HOME/.local/bin" ]] && path=("$HOME/.local/bin" $path)

# Volta (Node version manager)
if [[ -d "$HOME/.volta" ]]; then
  export VOLTA_HOME="$HOME/.volta"
  path=("$VOLTA_HOME/bin" $path)
fi

# Bun
if [[ -d "$HOME/.bun" ]]; then
  export BUN_INSTALL="$HOME/.bun"
  path=("$BUN_INSTALL/bin" $path)
fi

# Cargo (Rust)
[[ -d "$HOME/.cargo/bin" ]] && path=("$HOME/.cargo/bin" $path)

# Android SDK
if [[ -d "$HOME/Library/Android/sdk" ]]; then
  export ANDROID_HOME="$HOME/Library/Android/sdk"
  path=("$ANDROID_HOME/emulator" "$ANDROID_HOME/platform-tools" $path)
fi

# Flutter
[[ -d "$HOME/development/flutter/bin" ]] && path=("$HOME/development/flutter/bin" $path)

# Antigravity
[[ -d "$HOME/.gemini/bin" ]] && path=("$HOME/.gemini/bin" $path)

# LM Studio
[[ -d "$HOME/.lmstudio/bin" ]] && path=("$HOME/.lmstudio/bin" $path)
