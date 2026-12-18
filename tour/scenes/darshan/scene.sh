# darshan's tour (sourced by session.sh): made-up documents (fakes/darshan: two PDFs written for the tour, the M82
# picture, a Markdown note) in a made-up home, so the system-wide search finds only them. Raw time is about at + 1.6 s.
term() { swaymsg -q "exec kitty --class tour-term -o confirm_os_window_close=0 $1"; }
at 0.4; shot desk
at 2.0; term "$R/fakes/darshan/run.sh $R"
# (the camera glides in at raw 5.6)
at 6.6; key J
at 8.8; key K
at 10.6; key plus
at 11.4; key plus
at 13.6; key equal
at 14.8; key f
at 15.4; wtype -s 400 -d 110 "tiling"
at 19.8; key Return
at 21.8; key z
at 24.0; key space; key u; key i
# (the camera glides back out at raw 29.0)
at 30.4; swaymsg -q '[app_id="tour-term"] kill'
at 31.4
