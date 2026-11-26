# ~/.zprofile — sourced for LOGIN shells only
# Evaluate Homebrew shellenv and other login-only PATH additions.

# ── Homebrew ───────────────────────────────────────────────────────────────────
for _brew_bin in "/opt/homebrew/bin/brew" "/usr/local/bin/brew" "/home/linuxbrew/.linuxbrew/bin/brew"; do
  if [[ -x "$_brew_bin" ]]; then
    eval "$("$_brew_bin" shellenv)"
    break
  fi
done
unset _brew_bin

# ── MacPorts (optional) ───────────────────────────────────────────────────────
if [[ -d /opt/local/bin ]]; then
  path=("/opt/local/bin" "/opt/local/sbin" $path)
fi

# ── login-only PATH additions (Homebrew Python / OpenJDK if installed) ───────
if command -v brew &>/dev/null; then
  _brew_pfx="$(brew --prefix)"
  for _py_ver in 3.12 3.11; do
    _py_bin="$_brew_pfx/opt/python@${_py_ver}/libexec/bin"
    if [[ -d "$_py_bin" ]]; then
      path=("$_py_bin" $path)
      break
    fi
  done
  unset _py_ver _py_bin

  _jdk="$_brew_pfx/opt/openjdk/bin"
  [[ -d "$_jdk" ]] && path=("$_jdk" $path)
  unset _jdk _brew_pfx
fi
