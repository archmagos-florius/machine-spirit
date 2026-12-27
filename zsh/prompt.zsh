# Machine Spirit: Independent | Sourced directly by zsh.
# Apple's git shim asks to install developer tools if no toolchain is selected.
typeset -g _machine_spirit_git_path=${commands[git]:-}
if [[ $_machine_spirit_git_path == /usr/bin/git ]] &&
   ! /usr/bin/xcode-select -p >/dev/null 2>&1; then
  _machine_spirit_git_path=''
fi

# Terminal's Basic profile can display ✎ without a Powerline font.
_machine_spirit_git() {
  [[ -n $_machine_spirit_git_path ]] || return 0
  local info line branch oid pencil
  info=$("$_machine_spirit_git_path" --no-optional-locks status --porcelain=v2 --branch \
    --no-ahead-behind --untracked-files=normal 2>/dev/null) || return 0

  for line in ${(f)info}; do
    case $line in
      '# branch.oid '*)  oid=${line##* } ;;
      '# branch.head '*) branch=${line#\# branch.head } ;;
      '# '*) continue ;;
      *) pencil=' ✎'; break ;;
    esac
  done
  [[ $branch == '(detached)' ]] && branch=${oid[1,7]}
  # Escape literal percent signs before zsh expands prompt sequences.
  print -nr -- " %F{magenta}(${branch//\%/%%}${pencil})%f"
}

setopt prompt_subst
PROMPT='%n@%m %F{blue}%~%f$(_machine_spirit_git) %(?.%#.%F{red}%#%f) '
