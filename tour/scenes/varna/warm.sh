. "$R/scenes/lib.sh"
# off camera: the terminal's place, big and centred (the rule's commands quoted, or swaymsg runs them now);
# started and drawn off camera, parked in the scratchpad (scenes/lib.sh)
swaymsg -q 'for_window [app_id="^tour-r$"] "floating enable, resize set 1440 820, move position center"'
rm -rf "$R/state/varna-home"
stage tour-r 30 -o font_size=13 env TOUR_STATE=$R/state $R/fakes/varna/run.sh $R/fakes/varna/shell.sh
