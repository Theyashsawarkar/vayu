# off camera: vinyasa in a throwaway home (fakes/varna: nothing it changes reaches the real desktop), big and centred,
# started and drawn, then parked in the scratchpad (scenes/lib.sh)
. "$R/scenes/lib.sh"
rm -rf "$R/state/varna-home"
swaymsg -q 'for_window [app_id="^dev.vayu.Vinyasa$"] "floating enable, resize set 1440 820, move position center"'
swaymsg -q "exec env TOUR_STATE=$R/state $R/fakes/varna/run.sh vinyasa"
waitfor "painted '^dev.vayu.Vinyasa\$' 800" 90; pause 1.0
swaymsg -q '[app_id="^dev.vayu.Vinyasa$"] move scratchpad'
