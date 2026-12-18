#!/bin/bash
# vesha in the made-up world: its own HOME and XDG dirs, in namespaces with no network and none of the machine's
# processes (so it never sees a real claude, and nothing is read or sent anywhere real)
F=${TOUR_STATE:?}/vesha-home; rm -rf "$F"; python3 "$(dirname "$0")/make.py" "$F"
cd "$F"
exec unshare -rnpf --mount-proc --kill-child env HOME="$F" XDG_STATE_HOME="$F/.local/state" XDG_CACHE_HOME="$F/.cache" XDG_CONFIG_HOME="$F/.config" \
  XDG_DATA_HOME="$F/.local/share" "$(command -v vesha)" "$@"
