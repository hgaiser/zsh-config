#!/bin/zsh

# Location for zsh plugins.
ZPLUGINDIR=$HOME/.local/share/zsh/plugins

# If you want to use zsh_unplugged, you can either copy/paste the plugin-load function
# here, source a Zsh file with the function, or just clone the repo
if [[ ! -d $ZPLUGINDIR/zsh_unplugged ]]; then
	git clone https://github.com/mattmc3/zsh_unplugged $ZPLUGINDIR/zsh_unplugged
fi
source $ZPLUGINDIR/zsh_unplugged/unplugged.zsh

# List of plugins to install.
plugins=(
	# Use typed command as substring search through history.
	zsh-users/zsh-history-substring-search

	# Suggest commands from history while typing.
	zsh-users/zsh-autosuggestions

	# Syntax highlighting for commands.
	zsh-users/zsh-syntax-highlighting

	# Prompt. The settings are in .p10k.zsh.
	romkatv/powerlevel10k
)

# The default color (8) is almost invisible on the gruvbox background.
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=7'

# Color settings. .zshrc loads this plugin early. Load it here only to download it.
[[ -r $gruvbox ]] || plugins+=(hgaiser/gruvbox-zsh)
unset gruvbox

# Load plugins.
plugin-load $plugins
