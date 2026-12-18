# vyakarana's tour: the key grammar it gives every terminal tool, shown in narada's demo (made-up mail): vim moves,
# Space and the which-key box, the help sheet, the palette. Event-driven (scenes/lib.sh step, fit.py); the terminal
# is staged in warm.sh.
. "$R/scenes/lib.sh"
Y='^tour-y$'
pause 1.6; mark start
reveal tour-y; mark open
pause 2.8; key j; pause 0.5; key j; pause 0.5; key j; pause 0.6; key k; pause 1.0
step "$Y" space; mark leader; pause 2.6; step "$Y" Escape; pause 0.6
step "$Y" question; mark help; pause 3.0; step "$Y" Escape; pause 0.6
step "$Y" space space; mark palette; pause 0.6; wtype -k Shift_L -s 80 -d 110 "reply"; pause 2.8; step "$Y" Escape Escape
mark out; pause 2.2
swaymsg -q '[app_id="^tour-y$"] kill'; pause 0.6; mark end
