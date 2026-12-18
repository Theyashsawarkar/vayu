# vyom's tour (sourced by session.sh): one runtime, many panels. The whole desktop, the camera glides in on the middle,
# where every panel opens; five panels open with their own keys, are used, and close; back out. Demo data only.
# (wtype drops a text's first character while the keymap changes: a Shift tap goes first)
type_slow() { wtype -k Shift_L -s 80 -d 95 "$1"; }
at 0.4; shot desk
at 2.4; panel dvara
# (the camera glides in at raw 4.0; raw time = at + ~1.5)
at 5.0; type_slow "fire"
at 7.6; close
at 8.4; panel ganit
at 9.4; type_slow "15% of 2400"
at 13.0; close
at 13.8; panel smriti
at 15.2; key Down
at 15.9; key Down
at 16.6; key Down
at 17.8; close
at 18.6; panel bhava
at 19.6; type_slow "rocket"
at 22.2; close
at 23.0; panel mudra
at 24.0; type_slow "workspace"
at 27.4; close
# (the camera glides back out at raw 29.3)
at 30.6
