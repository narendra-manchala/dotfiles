# config/zsh/functions.zsh — utility shell functions

# mkcd — make directory and cd into it
function mkcd() {
  mkdir -p "$1" && cd "$1" || return 1
}

# extract — smart archive extractor
function extract() {
  if [[ -z "$1" ]]; then
    echo "Usage: extract <archive>"
    return 1
  fi
  if [[ ! -f "$1" ]]; then
    echo "extract: '$1' is not a file"
    return 1
  fi
  case "$1" in
    *.tar.bz2) tar xjf "$1" ;;
    *.tar.gz) tar xzf "$1" ;;
    *.tar.xz) tar xJf "$1" ;;
    *.tar.zst) tar --use-compress-program=unzstd -xf "$1" ;;
    *.tar) tar xf "$1" ;;
    *.tbz2) tar xjf "$1" ;;
    *.tgz) tar xzf "$1" ;;
    *.bz2) bunzip2 "$1" ;;
    *.gz) gunzip "$1" ;;
    *.xz) unxz "$1" ;;
    *.zip) unzip "$1" ;;
    *.rar) unrar x "$1" ;;
    *.7z) 7z x "$1" ;;
    *.Z) uncompress "$1" ;;
    *) echo "extract: '$1' - unknown archive format" && return 1 ;;
  esac
}

# kill-port — kill process listening on a given port
function kill-port() {
  local port="${1:?Usage: kill-port <port>}"
  local pids
  pids="$(lsof -ti tcp:"$port")"
  if [[ -z "$pids" ]]; then
    echo "No process found on port $port"
    return 0
  fi
  echo "Killing PID(s): $pids on port $port"
  echo "$pids" | xargs kill -9
}

# serve — start a quick HTTP server in the current directory
function serve() {
  local port="${1:-8000}"
  if command -v python3 &>/dev/null; then
    echo "Serving at http://localhost:$port"
    python3 -m http.server "$port"
  elif command -v python &>/dev/null; then
    python -m SimpleHTTPServer "$port"
  else
    echo "serve: python not found"
    return 1
  fi
}

# ports — list open listening TCP ports
function ports() {
  lsof -iTCP -sTCP:LISTEN -P -n
}

# gclone — git clone and cd into the repo
function gclone() {
  local repo="${1:?Usage: gclone <repo-url> [dir]}"
  local dir="${2:-}"
  git clone "$repo" ${dir:+"$dir"} && {
    local name="${dir:-$(basename "$repo" .git)}"
    cd "$name" || return 1
  }
}
