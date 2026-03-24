# Dotfiles sync
alias dotfiles='/usr/bin/git --git-dir=$HOME/.cfg/ --work-tree=$HOME'

# Keeper SSH agent
export SSH_AUTH_SOCK='/Users/christian.frene/Library/Containers/com.callpod.keepermac.lite/Data/tmp/keeper-ssh-agent.sock'

# Added by Toolbox App
export PATH="$PATH:/Users/christian.frene/Library/Application Support/JetBrains/Toolbox/scripts"

# --------------------------------------------------
# Zsh completion setup
# --------------------------------------------------

# Load completions from https://github.com/zsh-users/zsh-completions
fpath+=(~/.zsh/zsh-completions/src)

# Homebrew completion
fpath+=($(brew --prefix)/share/zsh/site-functions)

autoload -Uz compinit && compinit

# Enable bash-style completion support in zsh
autoload -Uz bashcompinit
bashcompinit

# Case-insensitive matching
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Better menu selection (arrow-key navigation)
zstyle ':completion:*' menu select

# Use your system LS_COLORS:
#export LS_COLORS="di=34:ln=35:so=32:pi=33:ex=31"
export LSCOLORS=FxBxDxCxegedabagacad
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Grouping and descriptions (makes it feel “IDE-like”)
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}-- %d --%f'
zstyle ':completion:*:messages' format '%F{purple}%d%f'
zstyle ':completion:*:warnings' format '%F{red}No matches%f'

# Complete inside words (not just at end)
setopt COMPLETE_IN_WORD

# Automatically list options on ambiguous tab
setopt AUTO_MENU

# Show completion immediately
setopt ALWAYS_TO_END

# Caching (speeds things up)
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path ~/.zsh/cache

# Make sure Tab triggers completion:
bindkey '^I' complete-word

# For menu navigation:
#bindkey -M menuselect '^[[A' up-line-or-history
#bindkey -M menuselect '^[[B' down-line-or-history

# After completing a word, insert a trailing space if appropriate.
zstyle ':completion:*' squeeze-slashes true
zstyle ':completion:*' insert-unambiguous true
zstyle ':completion:*' add-space true

# --------------------------------------------------
# Prompt (zsh-native formatting)
# --------------------------------------------------
autoload -U colors && colors

#PS1="%F{green}%n@%m%f %F{blue}%~%f %# "
PS1="\[\033[36m\]\u\[\033[m\]@\[\033[32m\]\h:\[\033[33;1m\]\w\[\033[m\]\$ "

PROMPT='%F{cyan}%n%f@%F{green}%m%f:%F{yellow}%~%f$ '

# Enable colored ls output
export CLICOLOR=1
#export LSCOLORS=FxBxDxCxegedabagacad

# macOS terminal locale
export LC_ALL=en_US.UTF-8
export LANG=en_US.UTF-8

# nvm
export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"  # This loads nvm bash_completion
