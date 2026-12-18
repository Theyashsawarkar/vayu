# darpana's tour: an empty workspace, darpana opens, the camera glides in: the phone at a glance, its messages, its
# calls, the action log; back out. The phone and everyone on it are made up (darpana's scripts/demo-service.py).
at 0.4; shot desk
at 2.6; panel darpana
at 3.6; swaymsg -t get_tree > "$O/tree.json"
# (the camera glides in at raw 4.2)
at 8.0; shot home
at 9.0; key space
at 9.4; key g
at 9.8; key m
at 12.0; shot messages
at 13.0; key space
at 13.4; key g
at 13.8; key c
at 16.0; shot calls
at 17.0; key space
at 17.4; key g
at 17.8; key l
at 20.0; shot log
# (the camera glides back out at raw 21.4)
at 22.6; close
at 24.4
kill $demo_svc 2>/dev/null
