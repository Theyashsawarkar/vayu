# vishvakarma's tour: the app over a made-up home (four agents' empty folders, Vayu's public skills; fakes/vishvakarma,
# no network, none of the machine's processes). Skills, tools, agents; one sync gives every agent all of it.
# Event-driven (scenes/lib.sh step, fit.py); the terminal is staged in warm.sh.
. "$R/scenes/lib.sh"
W='^tour-k$'
pause 1.6; mark start
reveal tour-k; mark open
pause 2.6; key j; pause 0.7; key j; pause 0.7; key j; pause 1.6
step "$W" L; mark tools; pause 1.2; key j; pause 1.8
step "$W" L; mark agents; pause 2.6
step "$W" space r s; mark sync; pause 3.6
mark out; pause 2.2
swaymsg -q '[app_id="^tour-k$"] kill'; pause 0.6; mark end
