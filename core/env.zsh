# Machine Spirit: Independent | Shared by the CLI and zsh startup.
() {
	local current="${(%):-%x}"
	local root="${current:A:h:h}"

	typeset -g machine_spirit_core="$root/core"
	typeset -g machine_spirit_runtime="$root/runtime"
	typeset -g machine_spirit_bin="$root/runtime/bin"
	typeset -g machine_spirit_config="$root/config"
	typeset -g machine_spirit_config_zsh="$root/config/zsh"
	typeset -g machine_spirit_config_vim="$root/config/vim"
}
