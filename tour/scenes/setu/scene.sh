# setu's tour: an empty workspace, setu opens, the camera glides in: earbuds with each side's battery, every device,
# a filter by name; back out. Every device is made up (fakes/setu).
at 0.4; shot desk
at 2.6; panel setu
at 3.6; swaymsg -t get_tree > "$O/tree.json"
# (the camera glides in at raw 4.2)
at 8.0; shot buds
at 9.0; key j
at 10.4; shot keyboard
at 11.2; key j
at 13.4; shot speaker
at 14.2; key slash
at 14.9; wtype -s 200 -d 140 "desk"
at 17.4; shot filtered
at 18.6; key Escape
at 19.6; shot phone
# (the camera glides back out at raw 21.0)
at 22.2; close
at 24.0
