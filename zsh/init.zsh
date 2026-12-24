# Machine Spirit — native interactive zsh for macOS.
autoload -Uz compinit
compinit
HISTFILE=${HISTFILE:-$HOME/.zsh_history}
HISTSIZE=50000
SAVEHIST=10000
setopt hist_ignore_dups hist_ignore_space
alias ls='ls -G'
alias ll='ls -lh'

