# Do not print warning about switch to zsh
export BASH_SILENCE_DEPRECATION_WARNING=1

# Load .bashrc
#source ~/.bashrc

# 1Password ssh agent
export SSH_AUTH_SOCK=~/.1password/agent.sock

# Homebrew shell completion
#HOMEBREW_PREFIX="$(brew --prefix)"
#export BASH_COMPLETION_COMPAT_DIR="/usr/local/etc/bash_completion.d"
#export BASH_COMPLETION_COMPAT_DIR="$(brew --prefix)/etc/bash_completion.d"
#[ -f /usr/local/etc/bash_completion ] && . /usr/local/etc/bash_completion
#[[ -r "$HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh" ]] && . "$HOMEBREW_PREFIX/etc/profile.d/bash_completion.sh"

#if type brew &>/dev/null; then
#  HOMEBREW_PREFIX="$(brew --prefix)"
#  if [ -f "${HOMEBREW_PREFIX}/etc/profile.d/bash_completion.sh" ]; then
#    . "${HOMEBREW_PREFIX}/etc/profile.d/bash_completion.sh"
#  fi
#fi

if [ -f ~/.completions/brew-completion.bash ]; then
  . ~/.completions/brew-completion.bash
fi

if [ -f ~/.completions/brew-services-completion.bash ]; then 
  . ~/.completions/brew-services-completion.bash 
fi 

# Git autocompletion
if [ -f ~/.completions/git-completion.bash ]; then
  . ~/.completions/git-completion.bash
fi

# npm autocompletion
#if [ -f ~/.completions/npm-completion.bash ]; then
#  . ~/.completions/npm-completion.bash
#fi

# Django autocompletion
if [ -f ~/.completions/django-completion.bash ]; then
  . ~/.completions/django-completion.bash
fi

# Django autocompletion
if [ -f ~/.completions/poetry-completion.bash ]; then
  . ~/.completions/poetry-completion.bash
fi

# Github CLI autocompletion
if [ -f ~/.completions/gh-completion.bash ]; then
  . ~/.completions/gh-completion.bash
fi

# Yarn autocompletion
#if [ -f ~/.completions/yarn-completion.bash ]; then
#  . ~/.completions/yarn-completion.bash
#fi

# kubectl CLI autocompletion
#source <(kubectl completion bash)

# 1Password autocompletion  
if [ -f ~/.completions/1password-completion.bash ]; then 
  . ~/.completions/1password-completion.bash 
fi

# Temporal autocompletion
if [ -f ~/.completions/tctl-completion.bash ]; then
  . ~/.completions/tctl-completion.bash
fi

# Color code terminal text
export PS1="\[\033[36m\]\u\[\033[m\]@\[\033[32m\]\h:\[\033[33;1m\]\w\[\033[m\]\$ "
export CLICOLOR=1
export LSCOLORS=FxBxDxCxegedabagacad

# Use utf-8 when rendering text in the terminal
#export LC_ALL=no_NO.UTF-8
#export LANG=no_NO.UTF-8

#Setting macos terminal locale setting
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

# Python magick
alias python='python3.9'

export PATH="$(npm get prefix)/bin:$PATH"
export PATH="/opt/homebrew/opt/python@3.9/Frameworks/Python.framework/Versions/3.9/bin:$PATH"

export PYTHONPATH=/opt/homebrew/lib/python3.9/

# Aliases
alias refresh="git fetch && git rebase origin/develop"
#alias refresh="git fetch && git rebase origin/dev"
#alias yolopush="git commit -a --amend --no-edit && git push -f origin $(git rev-parse HEAD)"
alias kube="kubectl"
alias kubectx="kubectl config get-contexts"
alias kubens="kubectl get namespace"
alias kube-ur="kubectl config use-context arn:aws:eks:eu-west-1:770094384711:cluster/ursolutions_main"

alias ..="cd .."

alias air=$(go env GOPATH)/bin/air

eval "$(/opt/homebrew/bin/brew shellenv)"

# setup direnv
eval "$(direnv hook bash)"

# Created by `pipx` on 2022-06-30 13:01:48
export PATH="$PATH:/Users/christian/.local/bin"

# Krew config
export PATH="${KREW_ROOT:-$HOME/.krew}/bin:$PATH"

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init.bash 2>/dev/null || :

# Setting PATH for Python 3.12
# The original version is saved in .bash_profile.pysave
PATH="/Library/Frameworks/Python.framework/Versions/3.12/bin:${PATH}"
export PATH

# Setting PATH for Python 3.10
# The original version is saved in .bash_profile.pysave
PATH="/Library/Frameworks/Python.framework/Versions/3.10/bin:${PATH}"
export PATH

# Local LLM
ask() {
  docker model run ai/mistral "$*"
}

# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/christian/.lmstudio/bin"
# End of LM Studio CLI section

