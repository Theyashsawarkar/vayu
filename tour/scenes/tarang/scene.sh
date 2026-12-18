# tarang's tour: an empty workspace, tarang opens, the camera glides in: networks with live signal, the password typed
# right in the list, the hotspot one tab over; back out. Every network is made up (fakes/tarang).
type_slow() { wtype -k Shift_L -s 80 -d 100 "$1"; }      # (wtype drops a text's first character: a Shift tap goes first)
at 0.4; shot desk
at 2.6; panel tarang
at 3.6; swaymsg -t get_tree > "$O/tree.json"
# (the camera glides in at raw 4.2)
at 7.6; shot open
at 8.4; key j
at 9.2; key j
at 10.0; key j
at 10.8; key j
at 11.6; shot nearby
at 12.4; key Return
at 13.6; type_slow "quiet-reading-room"
at 16.2; wtype -M ctrl -k s -m ctrl
at 16.6; shot password
at 17.8; key Escape
at 18.8; key Tab
at 20.6; shot hotspot
# (the camera glides back out at raw 22.0)
at 23.2; close
at 25.0
