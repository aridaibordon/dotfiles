if [ -f ~/.aliases ]; then
  . ~/.aliases
fi

export PATH="$PATH:/opt/nvim-linux64/bin"

GREEN="\[\e[1;32m\]"
BLUE="\[\e[0;34m\]"
LIGHT_GREEN="\[\e[38;5;154m\]"
RESET="\[\e[0m\]"

get_git_branch() {
  local branch
  branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null) || return
  echo "(git:${branch}) "
}

set_prompt() {
  local git_branch="$(get_git_branch)"
  PS1="${GREEN}\u@\h ${BLUE}\w ${LIGHT_GREEN}${git_branch}${RESET}"
}

PROMPT_COMMAND=set_prompt
