# dvara's tour: an empty workspace, dvara opens, the camera glides in, the dock, a fuzzy search with the matched
# letters lit, an app's own actions, a command to run; back out. Nothing is opened (Enter is never pressed).
type_slow() { wtype -k Shift_L -s 80 -d 110 "$1"; }      # (wtype drops a text's first character: a Shift tap goes first)
at 0.4; shot desk
at 2.6; panel dvara
# (the camera glides in at raw 4.2)
at 7.0; shot dock
at 7.8; type_slow "vid"
at 9.4; shot search
at 10.4; key BackSpace; key BackSpace; key BackSpace
at 11.0; type_slow "chr"
at 12.6; key Escape
at 13.2; key j
at 14.0; key k
at 14.6; shot actions
at 15.6; key i
at 16.0; key BackSpace; key BackSpace; key BackSpace
at 16.6; type_slow "htop -d 5"
at 19.0; shot command
# (the camera glides back out at raw 20.4)
at 21.6; close
at 23.4
