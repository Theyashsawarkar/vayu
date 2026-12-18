# mudra's tour: an empty workspace, mudra opens, the camera glides in, a search by what a key does, each app's keys,
# every tool's Space keys; back out. Enter is never pressed (it would run the key).
type_slow() { wtype -k Shift_L -s 80 -d 100 "$1"; }      # (wtype drops a text's first character: a Shift tap goes first)
at 0.4; shot desk
at 2.6; panel mudra
# (the camera glides in at raw 4.2)
at 6.6; type_slow "volume"
at 9.2; shot search
at 10.0; key Escape
at 10.6; key j
at 11.2; key j
at 11.8; shot pick
at 12.8; key Tab
at 14.2; key Tab
at 15.6; key Tab
at 16.4; key j
at 17.0; key j
at 17.4; shot tabs
at 18.4; key space
at 19.0; key f
at 19.6; key l
at 21.0; key j
at 21.6; key j
at 22.4; shot leader
# (the camera glides back out at raw 24.2)
at 25.4; close
at 27.2
