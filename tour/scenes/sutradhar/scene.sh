# sutradhar's tour: an agent (left) drives a real browser (right) through sutradhar: it reads the page, types and
# picks the way you would, and the card number is handed to you, never typed. All a sandbox (fakes/sutradhar).
. "$R/scenes/lib.sh"
pause 1.6; mark start
reveal tour-s 110 200; reveal chromium 890 150; mark open
pause 3.0; go s
waitfor "[ -e $XDG_RUNTIME_DIR/mark-look ]" 30; mark look
waitfor "[ -e $XDG_RUNTIME_DIR/mark-act ]" 30; mark act
waitfor "[ -e $XDG_RUNTIME_DIR/mark-pay ]" 40; mark pay
waitfor "[ -e $XDG_RUNTIME_DIR/mark-end ]" 40; mark out
pause 2.2
swaymsg -q '[app_id="^tour-s$"] kill'; swaymsg -q '[app_id="^chromium"] kill'
pause 0.6; mark end
