# nauka's tour (sourced by session.sh): the tour's own Docker (fakes/docker/dind.sh: a made-up shop and blog), a made-up
# home. Raw time is about at + 1.6 s.
term() { swaymsg -q "exec kitty --class tour-term -o confirm_os_window_close=0 $1"; }
at 0.4; shot desk
at 1.0; term "$R/fakes/docker/nauka.sh $R"
# (the camera glides in at raw 7.6)
at 8.6; key j
at 9.4; key j
at 10.4; key 2
at 13.2; key 3
at 16.4; key Tab
at 17.6; key j
at 19.8; key Tab
at 21.4; key Tab
at 23.0; key Tab
# (the camera glides back out at raw 27.4)
at 28.8; swaymsg -q '[app_id="tour-term"] kill'
at 29.8
