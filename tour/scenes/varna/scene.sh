# varna's tour: a clean shell in a throwaway home (fakes/varna: no network, none of the machine's processes, so nothing
# reaches the real desktop): a theme's palette and roles, every theme, then applying one and what it rewrites.
# Event-driven (scenes/lib.sh, fit.py).
. "$R/scenes/lib.sh"
type_slow() { wtype -k Shift_L -s 80 -d 85 "$1"; }
pause 1.6; mark start
reveal tour-r
mark open
pause 1.2; mark show; run_cmd "varna show vayu"; pause 3.0
wtype -M ctrl -k l -m ctrl; pause 0.4
mark list; run_cmd "varna list"; pause 3.0
wtype -M ctrl -k l -m ctrl; pause 0.4
mark apply; run_cmd "varna apply rose-pine"; pause 3.6
mark out; pause 2.2
swaymsg -q '[app_id="^tour-r$"] kill'; pause 0.6; mark end
