. "$R/scenes/lib.sh"
# off camera: the switcher's terminal place, big and centred (the rule's commands quoted, or swaymsg runs them now);
# started and drawn off camera, parked in the scratchpad (scenes/lib.sh)
swaymsg -q 'for_window [app_id="^tour-v$"] "floating enable, resize set 1440 820, move position center"'
stage tour-v 800 -o font_size=13 $R/fakes/vesha/run.sh
