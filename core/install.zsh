# Machine Spirit: Centralized | Loaded by the CLI after env.zsh and ui.zsh.
machine_spirit_needs_newline() {
	local file="$1"
	[[ -n $(tail -c 1 "$file") ]]
}
machine_spirit_ensure_line() {
	local line="$1"
	local file="$2"

	if [[ ! -e "$file" ]]; then
		touch "$file" || return 1
	fi
	grep -Fqx -- "$line" "$file"
	case $? in
		0)
			return 0
			;;
		1)
			if machine_spirit_needs_newline "$file"; then
				print -r -- "" >> "$file" || return 1
			fi
			print -r -- "$line" >> "$file" || return 1
			;;
		*)
			print -ru2 -- "Unable to search ${file:A:t}"
			return 1
			;;
	esac
}

machine_spirit_prep_install() {
	local source_file="$1"
	local source_line="source ${(q)source_file}"
	local dest="$2"

	if [[ ! -f "$source_file" || ! -r "$source_file" ]]; then
		print -ru2 -- "Unable to source: $source_file"
		return 1
	fi

	if [[ -f "$dest" && $source_file == "$HOME/"* ]]; then
		local relative="${source_file#"$HOME/"}"
		local tilde_line="source ~/${(q)relative}"

		grep -Fqx -- "$tilde_line" "$dest" && return 0
	fi

	machine_spirit_ensure_line "$source_line" "$dest" 
}

machine_spirit_install_vim() {
	local source_file="$machine_spirit_config_vim/init.vim"
	local dest="$HOME/.vimrc"
	
	machine_spirit_prep_install "$source_file" "$dest"
}

machine_spirit_install_zsh() {
	local source_file="$machine_spirit_config_zsh/init.zsh"
	local dest="$HOME/.zshrc"
	
	machine_spirit_prep_install "$source_file" "$dest"
}
