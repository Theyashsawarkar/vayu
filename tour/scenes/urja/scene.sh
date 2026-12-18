# urja's tour: an empty workspace, urja opens (its demo numbers), the camera glides in: charge, time left and power draw,
# health, the power profile one key away; back out.
at 0.4; shot desk
at 2.6; vyom urja demo >/dev/null 2>&1
at 3.6; swaymsg -t get_tree > "$O/tree.json"
# (the camera glides in at raw 4.2)
at 8.0; shot open
at 11.0; key p
at 12.6; shot profile
at 13.8; key p
at 15.2; shot profile2
# (the camera glides back out at raw 16.8)
at 18.0; close
at 19.8
