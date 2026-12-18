# narada's tour (sourced by session.sh): `narada demo` (made-up mail, chats and people, a fake Google inside it) in a
# floating kitty; the camera glides in, then mail, the places, the Space menu and find. Raw time is about at + 1.6 s.
term() { swaymsg -q "exec kitty --class tour-term -o confirm_os_window_close=0 $1"; }
at 0.4; shot desk
at 2.0; term "narada demo"
# (the camera glides in at raw 5.6)
at 6.2; key j
at 7.0; key j
at 7.8; key k
at 10.8; key g; key t
at 12.8; key g; key t
at 15.6; key space
at 18.6; key Escape
at 19.6; key slash
at 20.2; type_slow "release"
at 23.6; key Escape
# (the camera glides back out at raw 26.6)
at 27.0; swaymsg -q '[app_id="tour-term"] kill'
at 28.4
