alias temp="cd /tmp"
alias sc="cd ~/source"

alias clochere="cloc --vcs=git --exclude-dir=node_modules,dist,build,coverage,cache --not-match-f='\.(lock|log)$' --timeout=0"

alias vim=nvim
alias n="nvim ."
alias lb="liquibase"
alias g="gitui"
alias air='$(go env GOPATH)/bin/air'

function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}
