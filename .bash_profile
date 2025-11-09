export BASH_SILENCE_DEPRECATION_WARNING=1

# Terminal text colors
export PS1="\[\033[36m\]\u\[\033[m\]@\[\033[32m\]\h:\[\033[33;1m\]\w\[\033[m\]\$ "
export CLICOLOR=1
export LSCOLORS=FxBxDxCxegedabagacad

# Homebrew bash autocompletion
if type brew &>/dev/null; then
  HOMEBREW_PREFIX="$(brew --prefix)"
  if [[ -r "${HOMEBREW_PREFIX}/etc/profile.d/bash_completion.sh" ]]; then
    source "${HOMEBREW_PREFIX}/etc/profile.d/bash_completion.sh"
  else
    for COMPLETION in "${HOMEBREW_PREFIX}/etc/bash_completion.d/"*; do
      [[ -r "$COMPLETION" ]] && source "$COMPLETION"
    done
  fi
fi

# Aliases
alias yolopush='git commit -a --amend --no-edit && git push -f origin $(git rev-parse --abbrev-ref HEAD)'
alias refreshrepo='git fetch && git rebase origin/master'




# Created by `pipx` on 2024-09-28 12:32:46
export PATH="$PATH:/Users/christian/.local/bin"

# pnpm
export PATH=~/Library/pnpm:$PATH
