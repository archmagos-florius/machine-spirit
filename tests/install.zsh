#!/bin/zsh -f
set -eu
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
root=${0:A:h:h}
scratch=$(mktemp -d "${TMPDIR:-/tmp}/machine-spirit.XXXXXXXX")
trap 'rm -rf -- "$scratch"' EXIT
export HOME=$scratch
unset ZDOTDIR
cd "$HOME"

install_spirit() { /bin/zsh -f "$root/install.zsh" "$@"; }
print 'original' > .vimrc
if install_spirit; then exit 1; fi
[[ ! -e .zshrc && $(<.vimrc) == original ]]
install_spirit --shell-only
[[ $(<.vimrc) == original ]]
install_spirit --replace
install_spirit
backups=(.machine-spirit-backup.*/.vimrc)
[[ $#backups == 1 && $(<"$backups[1]") == original ]]
[[ ! -e .oh-my-zsh && ! -e .vim/plugged ]]

# Start with no Git on PATH. The prompt must still work.
env -i HOME="$HOME" PATH=/bin TERM=xterm-256color LANG=en_US.UTF-8 \
  /bin/zsh -fic '
    source ~/.zshrc
    [[ -z $_machine_spirit_git_path && $+functions[compdef] == 1 ]] &&
    [[ $(print -P -- "$PROMPT") == *"%"* && -z $(_machine_spirit_git) ]]
  '

env -i HOME="$HOME" PATH=/usr/bin:/bin TERM=xterm-256color TERM_PROGRAM=Apple_Terminal \
  /usr/bin/vim -Nu "$HOME/.vimrc" -n -i NONE -es \
    '+if !exists("g:colors_name") || exists(":PlugInstall") || empty(maparg(" ps", "n")) | cquit | endif' \
    '+qa!'
print 'Offline installation tests passed.'
