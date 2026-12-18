#!/bin/sh
# gate.sh <name> <command...>: a terminal that stays empty (no cursor) until the scene says `go <name>`, then runs it
printf '\033[?25l'
while [ ! -e "$XDG_RUNTIME_DIR/go-$1" ]; do sleep 0.05; done
shift; exec "$@"
