# Machine Spirit: Centralized | Loaded by the CLI.
machine_spirit_section() {
	local div=""
	div="${(l:40::-:)div}"
	print -rl -- "$div" "$1" "$div"
}

machine_spirit_row() {
	printf "%-16s %s\n" "$1" "$2"
}
