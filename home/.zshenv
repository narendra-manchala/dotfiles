# ~/.zshenv — sourced for ALL shells (login, interactive, scripts)
# Keep this file FAST and MINIMAL. No output. No interactive features.

# ── XDG Base Directory ─────────────────────────────────────────────────────────
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"

# ── Clean up legacy environment variables ─────────────────────────────────────
unset ZSH ZSH_THEME P9K_SSH P9K_TTY
[[ "${ZDOTDIR:-}" == "$XDG_CONFIG_HOME/zsh" ]] && unset ZDOTDIR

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

# ── Homebrew (Apple Silicon, Intel Mac, Linuxbrew) ────────────────────────────
for _brew_prefix in "/opt/homebrew" "/usr/local" "/home/linuxbrew/.linuxbrew"; do
  if [[ -d "$_brew_prefix/bin" ]]; then
    export HOMEBREW_PREFIX="$_brew_prefix"
    export HOMEBREW_CELLAR="$_brew_prefix/Cellar"
    export HOMEBREW_REPOSITORY="$_brew_prefix"
    path=("$_brew_prefix/bin" "$_brew_prefix/sbin" $path)
    break
  fi
done
unset _brew_prefix

# ── Conditional PATH additions ────────────────────────────────────────────────
# Only prepend a directory if it actually exists on disk.

# ~/.local/bin and ~/dotfiles/bin (user scripts)
[[ -d "$HOME/.local/bin" ]] && path=("$HOME/.local/bin" $path)
[[ -d "$HOME/dotfiles/bin" ]] && path=("$HOME/dotfiles/bin" $path)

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

# Android SDK (macOS & Linux)
for _android_dir in "$HOME/Library/Android/sdk" "$HOME/Android/Sdk" "/opt/android-sdk"; do
  if [[ -d "$_android_dir" ]]; then
    export ANDROID_HOME="$_android_dir"
    path=("$ANDROID_HOME/emulator" "$ANDROID_HOME/platform-tools" $path)
    break
  fi
done
unset _android_dir

# Flutter (common install locations)
for _flutter_dir in "$HOME/development/flutter/bin" "$HOME/flutter/bin" "$HOME/.fvm/default/bin"; do
  if [[ -d "$_flutter_dir" ]]; then
    path=("$_flutter_dir" $path)
    break
  fi
done
unset _flutter_dir

# Antigravity
[[ -d "$HOME/.gemini/bin" ]] && path=("$HOME/.gemini/bin" $path)

# LM Studio
[[ -d "$HOME/.lmstudio/bin" ]] && path=("$HOME/.lmstudio/bin" $path)
