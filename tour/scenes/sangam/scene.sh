# sangam's tour (sourced by session.sh): the stand-in gh (fakes/sangam/bin/gh: made-up repos, people and pull requests,
# and it refuses any change) in a made-up home. Raw time is about at + 1.6 s.
term() { swaymsg -q "exec kitty --class tour-term -o confirm_os_window_close=0 $1"; }
sk() { wtype -M shift -k "$1" -m shift; }
at 0.4; shot desk
at 2.0; term "$R/fakes/sangam/run.sh $R"
# (the camera glides in at raw 7.6)
at 8.0; key j
at 9.4; key j
at 11.0; key k
at 11.6; key k
at 12.8; key 1
at 15.4; key 2
at 18.6; key 3
at 20.2; key j
at 23.6; sk l
at 26.0; sk l
# (the camera glides back out at raw 30.8)
at 31.4; swaymsg -q '[app_id="tour-term"] kill'
at 32.4
