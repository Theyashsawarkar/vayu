#!/bin/bash
# varna (and vinyasa, which drives it) in a throwaway home: nothing it writes reaches the real config or state, and in
# namespaces with no network and none of the machine's processes, no reload can reach the real desktop's tools
F=${TOUR_STATE:?}/varna-home; [ -d "$F" ] || mkdir -p "$F/.config" "$F/.local/state" "$F/.local/share" "$F/.cache"
cd "$F"
exec unshare -rnpf --mount-proc --kill-child env HOME="$F" XDG_STATE_HOME="$F/.local/state" XDG_CACHE_HOME="$F/.cache" XDG_CONFIG_HOME="$F/.config" \
  XDG_DATA_HOME="$F/.local/share" SWAYSOCK=/nonexistent I3SOCK=/nonexistent "$@"
