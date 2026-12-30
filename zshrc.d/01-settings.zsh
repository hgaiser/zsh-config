#!/bin/zsh

HISTFILE=$ZDOTDIR/history
HISTSIZE=100000
SAVEHIST=100000

# ^W removes part of a path separated by /.
WORDCHARS=${WORDCHARS/\/}

setopt share_history     # Save history immediately and share it between terminals.
setopt extended_history  # Save the time of each command.
setopt hist_ignore_space # Do not save commands that start with a space.
setopt auto_pushd        # Make cd push the old directory onto the directory stack.
setopt hist_ignore_dups  # Ignore duplicates for history.
setopt null_glob
