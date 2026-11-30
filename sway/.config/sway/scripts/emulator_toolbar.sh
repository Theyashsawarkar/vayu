#!/bin/sh
# Put the Android emulator's toolbar beside its (centred) phone. Sway centres
# the toolbar right after mapping it, so wait for that first.
sleep 1
tb='[class="^Emulator$" title="^Emulator$"]'
# The focused output's scale and size don't matter: sway's coordinates are
# logical, and the phone's own rectangle gives the place.
pos=$(swaymsg -t get_tree | jq -r '
    [.. | objects | select(.type? == "workspace") | . as $ws | .. | objects
     | select(.window_properties?.class? == "Emulator" and ((.name // "") | startswith("Android Emulator")))
     | "\(.rect.x + .rect.width + 8 - $ws.rect.x) \(.rect.y - $ws.rect.y + 8)"] | first // empty')
[ -n "$pos" ] || exit 0
# shellcheck disable=SC2086  # two numbers
set -- $pos
swaymsg "$tb move position $1 px $2 px" >/dev/null
