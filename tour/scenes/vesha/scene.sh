# vesha's tour: the switcher over a made-up world (three accounts, cached usage), in namespaces with no network and
# none of the machine's processes (fakes/vesha). Browse, switch, the folder rules, the leader strip and every key.
# Event-driven (scenes/lib.sh, fit.py).
. "$R/scenes/lib.sh"
pause 1.6; mark start
reveal tour-v
mark open
pause 3.0; mark browse
key j; pause 1.2; key j; pause 1.6; key k; pause 1.2
mark switch; key Return; pause 3.0
mark folders; key L; pause 3.2; key H; pause 0.8
mark leader; key space; pause 2.6; key Escape; pause 0.8
mark help; key question; pause 3.4; key Escape
mark out; pause 2.2
swaymsg -q '[app_id="^tour-v$"] kill'; pause 0.6; mark end
