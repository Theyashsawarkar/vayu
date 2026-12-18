#!/bin/bash
# vishvakarma in a made-up home: four agents' folders (empty, as on a new machine), no skills of the user's own (only
# Vayu's, which are public in its repo), in namespaces with no network and none of the machine's processes
F=${TOUR_STATE:?}/vk-home; rm -rf "$F"
mkdir -p "$F/.claude" "$F/.codex" "$F/.config/opencode" "$F/.gemini" "$F/.config/vishvakarma/skills" "$F/projects"
printf '{}\n' > "$F/.claude.json"
cd "$F/projects"
exec unshare -rnpf --mount-proc --kill-child env HOME="$F" XDG_STATE_HOME="$F/.local/state" XDG_CACHE_HOME="$F/.cache" XDG_CONFIG_HOME="$F/.config" \
  XDG_DATA_HOME="$F/.local/share" "$(command -v vishvakarma)" "$@"
