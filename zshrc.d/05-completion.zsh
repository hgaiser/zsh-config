#!/bin/zsh

# New versions of fzf contain the zsh integration. Old versions have it in separate
# files, and the location is different on each system.
if fzf_init="$(fzf --zsh 2>/dev/null)" && [[ -n "$fzf_init" ]]; then
	eval "$fzf_init"
else
	for dir in /usr/share/fzf /usr/share/fzf/shell /usr/share/doc/fzf/examples; do
		try_source $dir/key-bindings.zsh
		try_source $dir/completion.zsh
	done
	unset dir
fi
unset fzf_init

zstyle ':completion:*' auto-description '<%d>'
zstyle ':completion:*' completer _complete _ignored
zstyle ':completion:*' file-sort name
zstyle ':completion:*' format '[%d]'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' list-prompt %SAt %l: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' list-suffixes true
zstyle ':completion:*' menu select=1
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %l%s
zstyle ':completion:*' use-compctl true
zstyle ':completion:*' verbose true
zstyle :compinstall filename "$ZDOTDIR/.zshrc"

fpath+=("$HOME/.local/share/zsh/site-functions")
autoload -Uz compinit
compinit
