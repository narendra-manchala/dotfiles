# config/zsh/prompt.zsh — Starship prompt initialization

if command -v starship &>/dev/null; then
  eval "$(starship init zsh)"
else
  # Minimal fallback prompt if starship is not installed
  PROMPT='%F{blue}%~%f %F{green}❯%f '
fi
