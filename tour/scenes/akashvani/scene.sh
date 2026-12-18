# akashvani's tour: an empty workspace, a notification drops in, akashvani opens, the camera glides in: every app's
# history stacked, a stack opened, a full preview, do not disturb for an hour; back out. Every message is made up.
at 0.4; shot desk
at 1.0; notify-send -a narada "Meera Shah" "Slides are in the shared folder, have a look before 4."
at 3.0; shot popup
at 4.6; panel akashvani
at 5.6; swaymsg -t get_tree > "$O/tree.json"
# (the camera glides in at raw 6.2)
at 9.4; shot open
at 10.8; key l
at 12.6; shot stack
at 13.6; key j
at 14.4; key j
at 15.4; shot preview
at 16.4; wtype -M ctrl -k n -m ctrl
at 18.0; shot dnd
# (the camera glides back out at raw 19.4)
at 20.6; close
at 22.4
