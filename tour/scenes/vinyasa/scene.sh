# vinyasa's tour: the settings app over a throwaway home (fakes/varna): themes as cards that restyle the app as you
# move, then fonts and windows. Event-driven (scenes/lib.sh step, fit.py).
. "$R/scenes/lib.sh"
V='^dev.vayu.Vinyasa$'
STEP_WAIT=2   # the cards restyle the app with a moving animation: the screen never settles, so wait at most 2 s a key
pause 1.6; mark start
reveal dev.vayu.Vinyasa; mark open; swaymsg -t get_tree > "$O/tree.json"
pause 2.6
L() { wtype -M shift -k l -m shift; }   # a capital L with Shift held (a bare -k L reads as l)
key l; mark theme; pause 1.2                                # into the cards: the one under the keyboard lights up
key h; pause 0.9; key Return; pause 1.8                     # Tokyo Night: Enter picks it, the app restyles
key h; pause 0.9; key Return; pause 1.8                     # Rosé Pine
key l; pause 0.7; key l; pause 0.9; key Return; pause 1.4   # back to Vayu's own look
L; pause 0.9; L; mark fonts; pause 2.8                      # Theme editor, then Fonts
L; pause 0.9; L; mark windows; pause 3.0                    # Wallpaper, then Windows & gaps
mark out; pause 2.2
swaymsg -q '[app_id="^dev.vayu.Vinyasa$"] kill'; pause 0.6; mark end
