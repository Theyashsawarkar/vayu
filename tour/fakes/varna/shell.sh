#!/bin/bash
# a clean shell for varna's tour, inside run.sh's throwaway home and namespaces: a short prompt, no history, no rc;
# each time the prompt comes back it says so (a file the scene waits on)
export PS1='\[\e[38;5;245m\]~\[\e[0m\] \[\e[38;5;183m\]❯\[\e[0m\] ' HISTFILE=/dev/null
export PROMPT_COMMAND='echo $EPOCHREALTIME > "$XDG_RUNTIME_DIR/tour-prompt"'
exec bash --norc --noprofile -i
