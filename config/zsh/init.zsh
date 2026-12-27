# Machine Spirit: Independent | Loaded by zsh, sources core/env.zsh directly.
() {
	local current="${(%):-%x}"
	local root="${current:A:h:h:h}"
	source "$root/core/env.zsh"
} || return 1
typeset -U PATH path
export PATH="$machine_spirit_bin:$PATH"
