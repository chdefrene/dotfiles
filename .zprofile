# Keeper SSH agent
export SSH_AUTH_SOCK='/Users/christian.frene/Library/Containers/com.callpod.keepermac.lite/Data/tmp/keeper-ssh-agent.sock'

# Added by Toolbox App
export PATH="$PATH:/Users/christian.frene/Library/Application Support/JetBrains/Toolbox/scripts"

# Homebrew shell completion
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

if [ -f ~/.completions/gh-completion.bash ]; then
  . ~/.completions/gh-completion.bash
fi

# Color code terminal text
export PS1="\[\033[36m\]\u\[\033[m\]@\[\033[32m\]\h:\[\033[33;1m\]\w\[\033[m\]\$ "
export CLICOLOR=1
export LSCOLORS=FxBxDxCxegedabagacad

#Setting macos terminal locale setting
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8