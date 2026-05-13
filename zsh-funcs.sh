#!/bin/zsh

d() {
  local dir
  dir=$(
    dirs -v \
    | tail -n +2 \
    | fzf --no-preview --layout=reverse --height=40% --prompt="dirs> " \
    | awk '{$1=""; sub(/^ +/, ""); print}'
  ) || return
  eval cd "$dir"
}

d-widget() {
  d
  zle reset-prompt
}

zle -N d-widget
bindkey '^[d' d-widget
