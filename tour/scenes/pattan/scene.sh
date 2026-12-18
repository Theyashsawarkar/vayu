# pattan's tour (sourced by session.sh): fakes/docker/pattan.sh, its own network and process namespaces holding three
# made-up dev servers, a made-up home. Raw time is about at + 1.6 s.
term() { swaymsg -q "exec kitty --class tour-term -o confirm_os_window_close=0 $1"; }
at 0.4; shot desk
at 1.0; term "$R/fakes/docker/pattan.sh $R"
# (the camera glides in at raw 12.6)
at 13.6; key j
at 14.6; key j
at 15.6; key k
at 17.6; key Tab
at 20.4; wtype -M shift -k Tab -m shift
at 22.0; key slash
at 22.6; wtype -s 300 -d 120 "portal"
at 25.6; key Escape
at 27.0; key d; key d
# (the camera glides back out at raw 33.4)
at 34.8; swaymsg -q '[app_id="tour-term"] kill'
at 35.8
