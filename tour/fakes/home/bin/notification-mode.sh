#!/bin/bash
# the tour's notification-mode: sets the mode on the tour's own akashvani (inside the private session) and keeps a copy
. "$(dirname "$0")/_state"; mkdir -p "$ST/notification-mode"; m=${1:-normal}
echo "$m" > "$ST/notification-mode/current"; akashvani mode -s "$m" >/dev/null 2>&1
