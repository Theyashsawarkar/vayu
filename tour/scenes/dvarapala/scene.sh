# dvarapala's tour (sourced by session.sh): its real approval window on a made-up request (fakes/dvarapala/run.sh: every
# command as root, ekatva's socket hidden so nothing reaches the phone). It only ever denies: Enter is never pressed.
# Raw time is about at + 1.6 s.
at 0.4; shot desk
at 1.4; "$R/fakes/dvarapala/run.sh" >/dev/null 2>&1 &
# (the camera glides in at raw 7.6)
at 13.4; key Escape
at 14.6; key j
at 15.6; key x
at 17.0; key k
at 18.4; key i
at 19.2; wtype -s 300 -d 150 "not-a-real-one"
at 23.0; key Escape
at 24.4; key Escape
# (the camera glides back out at raw 26.6)
at 28.0
