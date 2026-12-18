# ganit's tour: an empty workspace, ganit opens, the camera glides in (camera.py), sums answered as you type, kept on
# the tape, units and currency, then the converter; back out. Its tape is a private copy (real-record.sh / headless).
# (wtype drops a text's first character while the keymap changes: a Shift tap goes first)
type_slow() { wtype -k Shift_L -s 80 -d 95 "$1"; }
at 0.4; shot desk
at 2.6; panel ganit
# (the camera glides in at raw 4.2)
at 6.6; type_slow "12% of 3897 + 18"
at 9.4; shot live
at 10.2; key Return
at 11.0; type_slow "sqrt(2) * pi"
at 12.8; key Return
at 13.6; type_slow "60 mph to km/h"
at 15.4; shot units
at 16.0; key Return
at 16.8; type_slow "250 usd to inr"
at 18.8; shot money
at 19.6; key Return
at 20.6; key Escape
at 21.2; key k
at 21.8; key k
at 22.4; shot tape
at 23.4; key Tab
at 24.2; shot convert
at 24.8; key i
at 25.2; key BackSpace; key BackSpace; key BackSpace
at 25.8; type_slow "1500"
at 27.4; shot temp
# (the camera glides back out at raw 28.6)
at 29.8; close
at 31.6
