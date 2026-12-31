#!/bin/zsh

# Ctrl-G: replace the text on the prompt with a command from an LLM.
# The command does not run until you press enter.
if test_command aichat; then
	function _aichat_command {
		[[ -n "$BUFFER" ]] || return
		local request="$BUFFER" result
		local prompt="Convert the request to exactly one zsh command line for $OSTYPE.
Reply with the command only: one line, no explanation, no alternatives, no comments, no markdown.
Combine steps with pipes or &&. Use the current directory unless the request names another location."
		# The options of eza are different from those of ls.
		if [[ "${aliases[ls]}" == eza* ]]; then
			prompt+="
The commands ls and tree are aliases for eza. To use the standard ls, write: command ls"
		fi

		zle -R "Asking aichat..."
		if result="$(aichat --prompt "$prompt" "$request" 2>&1 < /dev/null)" && [[ -n "$result" ]]; then
			BUFFER="$result"
			CURSOR=$#BUFFER
		else
			zle -M "aichat failed: $result"
		fi
	}
	zle -N _aichat_command
	bindkey '^G' _aichat_command
fi
