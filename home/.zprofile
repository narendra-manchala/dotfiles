# ~/.zprofile — sourced for LOGIN shells only
# Evaluate Homebrew shellenv and other login-only PATH additions.

# ── Homebrew ───────────────────────────────────────────────────────────────────
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
fi

# ── MacPorts (optional) ───────────────────────────────────────────────────────
if [[ -d /opt/local/bin ]]; then
  path=("/opt/local/bin" "/opt/local/sbin" $path)
fi

# ── login-only PATH additions ─────────────────────────────────────────────────
# Homebrew-installed Python (prefer over system Python)
for _py_ver in 3.12 3.11; do
  _py_bin="$(brew --prefix 2>/dev/null)/opt/python@${_py_ver}/libexec/bin"
  if [[ -d "$_py_bin" ]]; then
    path=("$_py_bin" $path)
    break
  fi
done
unset _py_ver _py_bin

# Homebrew-installed OpenJDK
_jdk="$(brew --prefix 2>/dev/null)/opt/openjdk/bin"
[[ -d "$_jdk" ]] && path=("$_jdk" $path)
unset _jdk
