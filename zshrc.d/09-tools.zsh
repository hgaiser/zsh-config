#!/bin/zsh

# A smarter cd. Use `z <name>` to jump and `zi` to select from a list.
if test_command zoxide; then
	eval "$(zoxide init zsh)"
fi

# History search on ^R. Settings are in ~/.config/atuin/config.toml.
if test_command atuin; then
	eval "$(atuin init zsh)"
fi
