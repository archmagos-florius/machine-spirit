#!/bin/zsh -f
set -eu

usage() {
  print 'Usage: /bin/zsh -f install.zsh [--shell-only] [--replace]
  Default: standalone zsh and Vim settings using only macOS tools.
  --shell-only Leave Vim untouched.
  --replace    Move conflicting startup files to a private backup first.'
}

root=${0:A:h}
vim_setup=1 replace=0
for arg in "$@"; do
  case $arg in
    --shell-only) vim_setup=0 ;;
    --replace) replace=1 ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; exit 2 ;;
  esac
done

die() { print -ru2 -- "$*"; exit 1; }
[[ -n ${HOME:-} && -d $HOME && ${ZDOTDIR:-$HOME} == "$HOME" ]] ||
  die 'Machine Spirit expects startup files in $HOME (no custom ZDOTDIR).'
# Assemble standalone files so the downloaded folder can be removed.
export PATH=/usr/bin:/bin:/usr/sbin:/sbin
cd "$root"
typeset -A contents
contents[.zshrc]=$(cat zsh/init.zsh zsh/prompt.zsh)
print -r -- "$contents[.zshrc]" | /bin/zsh -fn
if (( vim_setup )); then
  contents[.vimrc]=$(cat settings.vim mappings.vim navigation.vim theme.vim)
fi

typeset -a pending conflicts
for name in ${(k)contents}; do
  file=$HOME/$name
  if [[ -e $file || -L $file ]]; then
    [[ ! -d $file ]] || die "Refusing to replace directory: $file"
    if [[ -f $file ]] && print -r -- "$contents[$name]" | cmp -s - "$file"; then
      continue
    fi
    conflicts+=("$name")
  fi
  pending+=("$name")
done
if (( $#conflicts && ! replace )); then
  die "Existing startup files: $conflicts. Review them first, then use --replace to back them up."
fi

if (( $#conflicts )); then
  backup=$(mktemp -d "$HOME/.machine-spirit-backup.XXXXXXXX")
  print -r -- "Previous files: $backup"
  for name in $conflicts; do
    mv "$HOME/$name" "$backup/$name"
  done
fi
setopt noclobber
for name in $pending; do
  print -r -- "$contents[$name]" > "$HOME/$name"
done
print 'Machine Spirit is ready. Open a new Terminal tab.'
