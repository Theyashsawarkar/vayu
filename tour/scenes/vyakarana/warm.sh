. "$R/scenes/lib.sh"
# off camera: the terminal's place, big and centred (the rule's commands quoted, or swaymsg runs them now);
# started and drawn off camera, parked in the scratchpad (scenes/lib.sh)
swaymsg -q 'for_window [app_id="^tour-y$"] "floating enable, resize set 1440 820, move position center"'
stage tour-y 800 -o font_size=13 narada demo
