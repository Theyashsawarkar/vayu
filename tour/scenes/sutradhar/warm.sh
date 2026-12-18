# off camera: the sandbox (a throwaway Chromium with sutradhar, a test daemon, a made-up cafe) started and connected,
# the agent's terminal and the browser drawn and parked in the scratchpad (scenes/lib.sh)
. "$R/scenes/lib.sh"; rm -f "$XDG_RUNTIME_DIR"/go-* "$XDG_RUNTIME_DIR"/mark-* "$XDG_RUNTIME_DIR"/sutradhar-ready
swaymsg -q 'for_window [app_id="^tour-s$"] "floating enable, resize set 760 700"'
swaymsg -q 'for_window [app_id="^chromium"] "floating enable, resize set 940 780"'
swaymsg -q "exec $KITTY --class tour-s -o font_size=12 sh -c \"node $R/fakes/sutradhar/demo.mjs $R 2>>$O/demo.err\""
waitfor "[ -e $XDG_RUNTIME_DIR/sutradhar-ready ]" 120; pause 2.5
swaymsg -q '[app_id="^chromium"] move scratchpad'; swaymsg -q '[app_id="^tour-s$"] move scratchpad'
