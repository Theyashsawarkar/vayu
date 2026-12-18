# off camera: both terminals started and drawn, parked in the scratchpad (scenes/lib.sh), their commands gated
. "$R/scenes/lib.sh"; rm -f "$XDG_RUNTIME_DIR"/go-*
F=$R/fakes/pranali
swaymsg -q 'for_window [app_id="^tour-[ad]$"] "floating enable, resize set 740 560"'
stage tour-d -1 -o font_size=12.5 $(gate d $F/run-daemon.sh)
stage tour-a -1 -o font_size=12.5 $(gate a python3 $F/agent.py)
