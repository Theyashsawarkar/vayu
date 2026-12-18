# smriti's tour: an empty workspace, smriti opens, the camera glides in: the clipboard grouped by time, links and
# commands told apart, a pin, a search; back out. The clipboard holds only made-up entries (session.sh).
type_slow() { wtype -k Shift_L -s 80 -d 100 "$1"; }      # (wtype drops a text's first character: a Shift tap goes first)
at 0.4; shot desk
at 2.6; panel smriti
at 3.6; swaymsg -t get_tree > "$O/tree.json"
# (the camera glides in at raw 4.2)
at 7.4; shot open
at 8.2; key Escape
at 8.8; key j
at 9.6; key j
at 10.4; key j
at 11.0; shot kinds
at 12.0; key m
at 13.4; shot pinned
at 14.4; key i
at 14.8; type_slow "vyom"
at 16.8; shot search
# (the camera glides back out at raw 18.2)
at 19.4; close
at 21.2
